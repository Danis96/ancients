//
//  OutlinePathParserTests.swift
//  ancientPlacesTests
//

import SwiftUI
import Testing
@testable import ancientPlaces

struct OutlinePathParserTests {
    @Test func parsesHeaderAndSubpaths() throws {
        let text = """
        # test outline. width = 5000
        M0,0 L100,0 C100,50 50,100 0,100 Z
        M10,10 L20,10 L20,20 Z
        """
        let outline = try OutlinePathParser.parse(text)
        #expect(outline.width == 5000)
        #expect(outline.aspectRatio == 0.5)
        #expect(outline.subpaths.count == 2)
        #expect(outline.combined.boundingRect == CGRect(x: 0, y: 0, width: 100, height: 100))
    }

    @Test func missingWidthFails() {
        #expect(throws: OutlinePathParser.ParseError.missingWidth) {
            try OutlinePathParser.parse("M0,0 L1,1 Z")
        }
    }

    @Test func badPointFails() {
        #expect(throws: OutlinePathParser.ParseError.badPoint("1;2")) {
            try OutlinePathParser.parse("# width = 1\nM1;2 Z")
        }
    }

    @Test func incompleteCurveFails() {
        #expect(throws: OutlinePathParser.ParseError.incompleteCurve) {
            try OutlinePathParser.parse("# width = 1\nM0,0 C1,1 2,2 Z")
        }
    }

    @Test func bundledGenieLoads() throws {
        let outline = try #require(Outline.genie)
        #expect(outline.subpaths.count > 50)
        #expect(outline.aspectRatio > 0.5 && outline.aspectRatio < 1)
    }
}
