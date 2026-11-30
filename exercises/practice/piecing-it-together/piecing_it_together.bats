#!/usr/bin/env bats
load bats-extra

# generated on 2026-11-30T16:38:04+00:00

test_1000_pieces_puzzle_with_1_6_aspect_ratio() { # @test
    # [[ $BATS_RUN_SKIPPED == "true" ]] || skip
    run bash piecing_it_together.sh "pieces=1000" "aspectRatio=1.6"
    assert_success
    assert_line --index 0 "pieces: 1000"
    assert_line --index 1 "border: 126"
    assert_line --index 2 "inside: 874"
    assert_line --index 3 "rows: 25"
    assert_line --index 4 "columns: 40"
    assert_line --index 5 "aspectRatio: 1.6"
    assert_line --index 6 "format: landscape"
}

test_square_puzzle_with_32_rows() { # @test
    [[ $BATS_RUN_SKIPPED == "true" ]] || skip
    run bash piecing_it_together.sh "rows=32" "format=square"
    assert_success
    assert_line --index 0 "pieces: 1024"
    assert_line --index 1 "border: 124"
    assert_line --index 2 "inside: 900"
    assert_line --index 3 "rows: 32"
    assert_line --index 4 "columns: 32"
    assert_line --index 5 "aspectRatio: 1.0"
    assert_line --index 6 "format: square"
}

test_400_pieces_square_puzzle_with_only_inside_pieces_and_aspect_ratio() { # @test
    [[ $BATS_RUN_SKIPPED == "true" ]] || skip
    run bash piecing_it_together.sh "inside=324" "aspectRatio=1.0"
    assert_success
    assert_line --index 0 "pieces: 400"
    assert_line --index 1 "border: 76"
    assert_line --index 2 "inside: 324"
    assert_line --index 3 "rows: 20"
    assert_line --index 4 "columns: 20"
    assert_line --index 5 "aspectRatio: 1.0"
    assert_line --index 6 "format: square"
}

test_1500_pieces_landscape_puzzle_with_30_rows_and_5_3_aspect_ratio() { # @test
    [[ $BATS_RUN_SKIPPED == "true" ]] || skip
    run bash piecing_it_together.sh "rows=30" "aspectRatio=1.6666666666666667"
    assert_success
    assert_line --index 0 "pieces: 1500"
    assert_line --index 1 "border: 156"
    assert_line --index 2 "inside: 1344"
    assert_line --index 3 "rows: 30"
    assert_line --index 4 "columns: 50"
    assert_line --index 5 "aspectRatio: 1.6666666666666667"
    assert_line --index 6 "format: landscape"
}

test_300_pieces_portrait_puzzle_with_70_border_pieces() { # @test
    [[ $BATS_RUN_SKIPPED == "true" ]] || skip
    run bash piecing_it_together.sh "pieces=300" "border=70" "format=portrait"
    assert_success
    assert_line --index 0 "pieces: 300"
    assert_line --index 1 "border: 70"
    assert_line --index 2 "inside: 230"
    assert_line --index 3 "rows: 25"
    assert_line --index 4 "columns: 12"
    assert_line --index 5 "aspectRatio: 0.48"
    assert_line --index 6 "format: portrait"
}

test_puzzle_with_insufficient_data() { # @test
    [[ $BATS_RUN_SKIPPED == "true" ]] || skip
    run bash piecing_it_together.sh "pieces=1500" "format=landscape"
    assert_failure
    assert_output --partial "Insufficient data"
}

test_puzzle_with_contradictory_data() { # @test
    [[ $BATS_RUN_SKIPPED == "true" ]] || skip
    run bash piecing_it_together.sh "rows=100" "columns=1000" "format=square"
    assert_failure
    assert_output --partial "Contradictory data"
}
