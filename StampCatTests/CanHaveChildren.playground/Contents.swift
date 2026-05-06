import Foundation

protocol P {
    associatedtype C where C:Identifiable, C:P
    var id: UUID { get set }
    var c: [ C ]{ get set }
    func a( c1: C )
}

extension P {
    func a( c1: C ) {
        c.append(c1)
    }
}

struct TestCanHaveChildren: P, Identifiable {  // Type 'TestCanHaveChildren' does not conform to protocol 'P'
    typealias C = Self
    var id = UUID()
    var c: [ TestCanHaveChildren ]
}
