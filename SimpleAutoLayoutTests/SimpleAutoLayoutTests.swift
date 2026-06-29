//
//  SimpleAutoLayoutTests.swift
//  SimpleAutoLayoutTests
//
//  Created by Bao Lei on 4/9/16.
//  Copyright © 2016 Bao Lei. All rights reserved.
//

import XCTest
import UIKit
@testable import SimpleAutoLayout

class SimpleAutoLayoutTests: XCTestCase {

    func testPlaceAddsSubviewAndDisablesAutoresizingMask() {
        let superview = UIView()
        let view = UIView()
        SimpleAutoLayout(on: superview).place(view, from: [.left: 0, .top: 0])
        XCTAssertTrue(superview.subviews.contains(view))
        XCTAssertFalse(view.translatesAutoresizingMaskIntoConstraints)
    }

    func testPlaceCreatesEdgeAndSizeConstraints() {
        let superview = UIView()
        let view = UIView()
        let sal = SimpleAutoLayout(on: superview)
        sal.place(view, from: [.left: 10, .top: 20], size: [.w: 100, .h: 50])

        XCTAssertEqual(sal.constraint(view, a1: .left, item2: superview, a2: .left)?.constant, 10)
        XCTAssertEqual(sal.constraint(view, a1: .top, item2: superview, a2: .top)?.constant, 20)
        XCTAssertEqual(sal.constraint(view, a1: .width)?.constant, 100)
        XCTAssertEqual(sal.constraint(view, a1: .height)?.constant, 50)
    }

    func testGoRightCreatesHorizontalSpacingConstraint() {
        let superview = UIView()
        let viewA = UIView()
        let viewB = UIView()
        let sal = SimpleAutoLayout(on: superview)
        sal.place(viewA, from: [.left: 0, .top: 0], size: [.w: 50, .h: 50])
            .goRight(viewB, distance: 10, size: [.w: 50, .h: 50])

        let spacing = sal.constraint(viewB, a1: .left, item2: viewA, a2: .right)
        XCTAssertNotNil(spacing)
        XCTAssertEqual(spacing?.constant, 10)
        XCTAssertTrue(superview.subviews.contains(viewB))
    }

    func testAspectRatioUsesMultiplier() {
        let superview = UIView()
        let view = UIView()
        let sal = SimpleAutoLayout(on: superview)
        sal.place(view, from: [.left: 0, .top: 0]).aspectRatio(view, 2)

        let ratio = sal.constraint(view, a1: .width, item2: view, a2: .height)
        XCTAssertNotNil(ratio)
        XCTAssertEqual(ratio?.multiplier, 2)
    }

    func testUpdateConstantChangesExistingConstraint() {
        let superview = UIView()
        let view = UIView()
        let sal = SimpleAutoLayout(on: superview)
        sal.place(view, from: [.top: 10], size: [.w: 30, .h: 30])
        sal.updateConstant(view, a1: .top, item2: superview, a2: .top, newConstant: 40)

        XCTAssertEqual(sal.constraint(view, a1: .top, item2: superview, a2: .top)?.constant, 40)
    }

    func testRemoveConstraint() {
        let superview = UIView()
        let view = UIView()
        let sal = SimpleAutoLayout(on: superview)
        sal.place(view, from: [.left: 5], size: [.w: 30, .h: 30])
        XCTAssertNotNil(sal.constraint(view, a1: .left, item2: superview, a2: .left))

        sal.removeConstraint(view, a1: .left, item2: superview, a2: .left)
        XCTAssertNil(sal.constraint(view, a1: .left, item2: superview, a2: .left))
    }

    func testDestroyAllConstraints() {
        let superview = UIView()
        let view = UIView()
        let sal = SimpleAutoLayout(on: superview)
        sal.place(view, from: [.left: 5, .top: 5], size: [.w: 30, .h: 30])
        XCTAssertGreaterThan(superview.constraints.count, 0)

        sal.destroyAllConstraints()
        XCTAssertEqual(superview.constraints.count, 0)
    }
}
