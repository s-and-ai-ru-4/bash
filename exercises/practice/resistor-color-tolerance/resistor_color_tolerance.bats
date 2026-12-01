#!/usr/bin/env bats
load bats-extra

# generated on 2026-12-01T04:34:50+00:00

test_orange_orange_black_and_red() { # @test
    # [[ $BATS_RUN_SKIPPED == "true" ]] || skip
    run bash resistor_color_tolerance.sh "orange" "orange" "black" "red"
    assert_success
    assert_output "33 ohms ±2%"
}

test_blue_grey_brown_and_violet() { # @test
    [[ $BATS_RUN_SKIPPED == "true" ]] || skip
    run bash resistor_color_tolerance.sh "blue" "grey" "brown" "violet"
    assert_success
    assert_output "680 ohms ±0.1%"
}

test_red_black_red_and_green() { # @test
    [[ $BATS_RUN_SKIPPED == "true" ]] || skip
    run bash resistor_color_tolerance.sh "red" "black" "red" "green"
    assert_success
    assert_output "2 kiloohms ±0.5%"
}

test_green_brown_orange_and_grey() { # @test
    [[ $BATS_RUN_SKIPPED == "true" ]] || skip
    run bash resistor_color_tolerance.sh "green" "brown" "orange" "grey"
    assert_success
    assert_output "51 kiloohms ±0.05%"
}

test_only_one_band() { # @test
    [[ $BATS_RUN_SKIPPED == "true" ]] || skip
    run bash resistor_color_tolerance.sh "black"
    assert_success
    assert_output "0 ohms"
}

test_orange_orange_yellow_black_and_brown() { # @test
    [[ $BATS_RUN_SKIPPED == "true" ]] || skip
    run bash resistor_color_tolerance.sh "orange" "orange" "yellow" "black" "brown"
    assert_success
    assert_output "334 ohms ±1%"
}

test_red_green_yellow_yellow_and_brown() { # @test
    [[ $BATS_RUN_SKIPPED == "true" ]] || skip
    run bash resistor_color_tolerance.sh "red" "green" "yellow" "yellow" "brown"
    assert_success
    assert_output "2.54 megaohms ±1%"
}

test_blue_grey_white_brown_and_brown() { # @test
    [[ $BATS_RUN_SKIPPED == "true" ]] || skip
    run bash resistor_color_tolerance.sh "blue" "grey" "white" "brown" "brown"
    assert_success
    assert_output "6.89 kiloohms ±1%"
}

test_violet_orange_red_and_grey() { # @test
    [[ $BATS_RUN_SKIPPED == "true" ]] || skip
    run bash resistor_color_tolerance.sh "violet" "orange" "red" "grey"
    assert_success
    assert_output "7.3 kiloohms ±0.05%"
}

test_brown_red_orange_green_and_blue() { # @test
    [[ $BATS_RUN_SKIPPED == "true" ]] || skip
    run bash resistor_color_tolerance.sh "brown" "red" "orange" "green" "blue"
    assert_success
    assert_output "12.3 megaohms ±0.25%"
}

test_brown_black_brown_yellow_and_violet() { # @test
    [[ $BATS_RUN_SKIPPED == "true" ]] || skip
    run bash resistor_color_tolerance.sh "brown" "black" "brown" "yellow" "violet"
    assert_success
    assert_output "1.01 megaohms ±0.1%"
}

test_brown_black_red_and_red() { # @test
    [[ $BATS_RUN_SKIPPED == "true" ]] || skip
    run bash resistor_color_tolerance.sh "brown" "black" "red" "red"
    assert_success
    assert_output "1 kiloohms ±2%"
}


test_invalid_color() { # @test
    [[ $BATS_RUN_SKIPPED == "true" ]] || skip
    run bash resistor_color_tolerance.sh "foo" "orange" "black" "red"
    assert_failure
    assert_output
}

test_invalid_tolerance_color() { # @test
    [[ $BATS_RUN_SKIPPED == "true" ]] || skip
    run bash resistor_color_tolerance.sh "orange" "orange" "black" "black"
    assert_failure
    assert_output
}

test_invalid_band_count() { # @test
    [[ $BATS_RUN_SKIPPED == "true" ]] || skip
    run bash resistor_color_tolerance.sh "orange" "orange"
    assert_failure
    assert_output
}

test_invalid_one_band_non_black() { # @test
    [[ $BATS_RUN_SKIPPED == "true" ]] || skip
    run bash resistor_color_tolerance.sh "brown"
    assert_failure
    assert_output
}
