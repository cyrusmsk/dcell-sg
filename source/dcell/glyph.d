/**
 * Glyphs module, defining a lot of common glyphs for dcell.
 *
 * Copyright: Copyright 2022 Garrett D'Amore
 * Authors: Garrett D'Amore
 * License:
 *   Distributed under the Boost Software License, Version 1.0.
 *   (See accompanying file LICENSE or https://www.boost.org/LICENSE_1_0.txt)
 *   SPDX-License-Identifier: BSL-1.0
 */
module dcell.glyph;

/**
 * Common symbols.
 */
class Glyph
{
    public enum
    {
        sterling = '£',
        downArrow = '↓',
        leftArrow = '←',
        rightArrow = '→',
        upArrow = '↑',
        bullet = '·',
        board = '░',
        checkerBoard = '▒',
        degree = '°',
        diamond = '◆',
        greaterThanEqual = '≥',
        pi = 'π',
        horizLine = '─',
        lantern = '§',
        plus = '┼',
        lessThanEqual = '≤',
        lowerLeftCorner = '└',
        lowerRightCorner = '┘',
        notEqual = '≠',
        plusMinus = '±',
        s1 = '⎺',
        s3 = '⎻',
        s7 = '⎼',
        s9 = '⎽',
        block = '█',
        topTee = '┬',
        rightTee = '┤',
        leftTee = '├',
        bottomTee = '┴',
        upperLeftCorner = '┌',
        upperRightCorner = '┐',
        vertLine = '│',
    }

    static immutable string[dchar] fallbacks = [
        sterling: "f",
        downArrow: "v",
        leftArrow: "<",
        rightArrow: ">",
        upArrow: "^",
        bullet: "o",
        board: "#",
        checkerBoard: ":",
        degree: "\\",
        diamond: "+",
        greaterThanEqual: ">",
        pi: "*",
        horizLine: "-",
        lantern: "#",
        plus: "+",
        lessThanEqual: "<",
        lowerLeftCorner: "+",
        lowerRightCorner: "+",
        notEqual: "!",
        plusMinus: "#",
        s1: "~",
        s3: "-",
        s7: "-",
        s9: "_",
        block: "#",
        topTee: "+",
        rightTee: "+",
        leftTee: "+",
        bottomTee: "+",
        upperLeftCorner: "+",
        upperRightCorner: "+",
        vertLine: "|",
    ];

}

/// Box drawing characters
enum Box
{
    tl = Glyph.upperLeftCorner,
    tr = Glyph.upperRightCorner,
    tt = Glyph.topTee,
    hl = Glyph.horizLine,
    vl = Glyph.vertLine,
    lt = Glyph.leftTee,
    rt = Glyph.rightTee,
    bl = Glyph.lowerLeftCorner,
    bt = Glyph.bottomTee,
    br = Glyph.lowerRightCorner,
    ct = Glyph.plus,

}
