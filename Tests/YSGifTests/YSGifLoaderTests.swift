import XCTest
@testable import YSGif

final class YSGifLoaderTests: XCTestCase {
    
    private let dummyGifName: String = "TestGif"
    private let sut: YSGifLoader = YSGifLoader()

    func test_loadGIF_whenGifNameExists_shouldReturnsNonNilImage() {
        // When
        let result: UIImage? = sut.loadGIF(named: dummyGifName, in: .module)
        
        // Then
        XCTAssertNotNil(
            result,
            "Expected non-nil image from valid GIF"
        )
    }
    
    func test_loadGIF_whenGifNameDoesNotExists_shouldReturnsNilImage() {
        // When
        let result: UIImage? = sut.loadGIF(named: "Nil", in: .module)
        
        // Then
        XCTAssertNil(
            result,
            "Expected nil image"
        )
    }

    func test_loadGIF_whenGifNameExists_andGifHasThreeFrames_shouldReturnImage_andShouldHaveCorrectFrameCount() {
        // When
        let result: UIImage? = sut.loadGIF(named: dummyGifName, in: .module)
        
        // Then
        XCTAssertNotNil(result?.images)
        XCTAssertEqual(
            result?.images?.count,
            3,
            "Expected three frames in TestGif"
        )
    }

    func test_loadGIF_whenGifNameExists_andGifHasThreeFPS_shouldReturnImage_andShouldHavePositiveDuration() {
        // When
        guard let result: UIImage = sut.loadGIF(named: dummyGifName, in: .module) else {
            XCTFail("Expected image was not nil")
            return
        }
        
        // Then
        XCTAssertTrue(
            result.duration > 0,
            "Expected duration to be greater than zero"
        )
    }
}
