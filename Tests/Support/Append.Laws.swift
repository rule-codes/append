public import Append

extension Append
where
    Accumulated: ~Copyable & ~Escapable,
    Next: ~Copyable & ~Escapable,
    Output: ~Copyable & ~Escapable
{

    @frozen
    public enum Laws {}
}

extension Append.Laws where Output: Equatable, Failure: Equatable {

    @inlinable
    public static func forwarding(
        _ appending: @escaping (_ accumulated: Accumulated, _ next: Next) throws(Failure) -> Output,
        _ accumulated: Accumulated,
        _ next: Next
    ) -> Bool {
        let witness = Append(appending: appending)
        let expected = Result { () throws(Failure) in try appending(accumulated, next) }
        let actual = Result { () throws(Failure) in try witness(accumulated, next) }
        return actual == expected
    }
}

extension Append.Laws where Failure == Never {

    @inlinable
    public static func tuple<each Element>(
        _ accumulated: (repeat each Element),
        _ next: Next,
        _ equal: (Output, Output) -> Bool
    ) -> Bool
    where Accumulated == (repeat each Element), Output == (repeat each Element, Next), Next: Copyable & Escapable {
        agrees(Append(), accumulated, next, (repeat each accumulated, next), equal)
    }

    @inlinable
    static func agrees(
        _ witness: Append,
        _ accumulated: Accumulated,
        _ next: Next,
        _ expected: Output,
        _ equal: (Output, Output) -> Bool
    ) -> Bool {
        equal(witness(accumulated, next), expected)
    }
}
