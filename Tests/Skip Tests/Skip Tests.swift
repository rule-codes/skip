import Skip
import Skip_Test_Support
import Testing

enum `Skip Tests` {}

extension `Skip Tests` {
    @Suite
    struct `Skip keeps one value and destroys the other` {

        @Test
        func `a scoped value is returned as it was passed in`() {
            let values = [42]
            let holds = Skip<Span<Int>, Token>.Laws.retention(
                values.span,
                dropping: Token(lifetime: Lifetime()),
                identical: { $0.isIdentical(to: $1) }
            )

            #expect(holds)
        }

        @Test
        func `a linear value is destroyed exactly once`() {
            let lifetime = Lifetime()
            let values = [42]
            let holds = Skip<Span<Int>, Token>.Laws.destruction(
                values.span,
                dropping: Token(lifetime: lifetime),
                destroyed: { lifetime.destroyed }
            )

            #expect(holds)
        }

        private final class Lifetime { var destroyed = 0 }
        private struct Token: ~Copyable {
            let lifetime: Lifetime
            deinit { lifetime.destroyed += 1 }
        }
    }

    @Suite
    struct `Skip stores nothing` {

        @Test
        func `every Skip is equal`() {
            let holds = Skip<Int, String>.Laws.equality()

            #expect(holds)
        }

        @Test
        func `every Skip hashes equally`() {
            let holds = Skip<Span<Int>, Int>.Laws.hashing()

            #expect(holds)
        }
    }
}
