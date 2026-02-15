import SwiftUI

struct Particle: Identifiable {
    let id = UUID()
    var x: CGFloat
    var y: CGFloat
    var size: CGFloat
    var opacity: Double
    var speed: CGFloat
    var angle: CGFloat // radians
}

struct ParticleView: View {
    let elapsedFraction: Double
    let centerDiameter: CGFloat
    let opacityMultiplier: Double
    let isActive: Bool

    @State private var particles: [Particle] = []
    @State private var lastSpawnTime: Date = .now

    private var spawnRadius: CGFloat {
        max(6, centerDiameter * 0.55)
    }

    private var particleBaseSize: CGFloat {
        max(1.5, centerDiameter * 0.10)
    }

    private var maxParticleCount: Int {
        Int(12 + 26 * elapsedFraction)
    }

    private var spawnRate: Double {
        max(0.05, 0.16 - 0.09 * elapsedFraction)
    }

    var body: some View {
        TimelineView(.animation(minimumInterval: 1.0 / 30)) { timeline in
            Canvas { context, size in
                let center = CGPoint(x: size.width / 2, y: size.height / 2)
                for particle in particles {
                    let rect = CGRect(
                        x: center.x + particle.x - particle.size / 2,
                        y: center.y + particle.y - particle.size / 2,
                        width: particle.size,
                        height: particle.size
                    )
                    context.opacity = particle.opacity * opacityMultiplier
                    context.fill(
                        Circle().path(in: rect),
                        with: .color(DS.Colors.greenAccent)
                    )
                }
            }
            .onChange(of: timeline.date) { _ in
                updateParticles()
            }
        }
        .onChange(of: isActive) { active in
            if !active {
                particles.removeAll()
            }
        }
        .frame(width: DS.Sizing.progressCircle, height: DS.Sizing.progressCircle)
    }

    private func updateParticles() {
        guard isActive else {
            if !particles.isEmpty {
                particles.removeAll()
            }
            return
        }

        let now = Date.now

        // Spawn new particles
        var newParticles = particles
        let timeSinceSpawn = now.timeIntervalSince(lastSpawnTime)
        if timeSinceSpawn >= spawnRate {
            let spawnCount = min(3, maxParticleCount - newParticles.count)
            for _ in 0 ..< max(0, spawnCount) {
                let angle = CGFloat.random(in: 0 ..< .pi * 2)
                let radius = CGFloat.random(in: 0 ... spawnRadius * 0.3)
                let sizeVariation = CGFloat.random(in: 0.5 ... 1.5)
                let p = Particle(
                    x: cos(angle) * radius,
                    y: sin(angle) * radius,
                    size: particleBaseSize * sizeVariation,
                    opacity: Double.random(in: 0.35 ... 0.9),
                    speed: CGFloat.random(in: 0.25 ... 1.0),
                    angle: angle + CGFloat.random(in: -0.5 ... 0.5)
                )
                newParticles.append(p)
            }
            lastSpawnTime = now
        }

        // Update positions and fade
        let limit = spawnRadius
        newParticles = newParticles.compactMap { p in
            var p = p
            p.x += cos(p.angle) * p.speed
            p.y += sin(p.angle) * p.speed
            p.opacity -= 0.008
            p.size += 0.05 * elapsedFraction

            let dist = sqrt(p.x * p.x + p.y * p.y)
            if p.opacity <= 0 || dist > limit {
                return nil
            }
            return p
        }

        particles = newParticles
    }
}
