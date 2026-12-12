/**
 * Key module for dcell containing definitiosn for various key strokes.
 *
 * Copyright: Copyright 2025 Garrett D'Amore
 * Authors: Garrett D'Amore
 * License:
 *   Distributed under the Boost Software License, Version 1.0.
 *   (See accompanying file LICENSE or https://www.boost.org/LICENSE_1_0.txt)
 *   SPDX-License-Identifier: BSL-1.0
 */
module dcell.key;

import std.string;
import std.algorithm;

/**
 * Key represents a single, unmodified key stroke.  Modifier keys are
 * not considered as Keys.
 */
enum Key
{
    none = 0,

    // NB: the low keys are empty because they are used for control
    // encodings.  But we translate them to graph with a payload char.
    // and ctrl modifier.

    // start of defined keys, numbered high to avoid conflicts
    graph = 128, // special indicating that key is a grapheme
    up,
    down,
    right,
    left,
    upLeft,
    upRight,
    downLeft,
    downRight,
    center,
    pgUp,
    pgDn,
    home,
    end,
    insert,
    del2, // secondary delete button, apart from DEL
    help,
    exit,
    clear,
    cancel,
    print,
    pause,
    backtab,
    f1,
    f2,
    f3,
    f4,
    f5,
    f6,
    f7,
    f8,
    f9,
    f10,
    f11,
    f12,
    f13,
    f14,
    f15,
    f16,
    f17,
    f18,
    f19,
    f20,
    f21,
    f22,
    f23,
    f24,
    f25,
    f26,
    f27,
    f28,
    f29,
    f30,
    f31,
    f32,
    f33,
    f34,
    f35,
    f36,
    f37,
    f38,
    f39,
    f40,
    f41,
    f42,
    f43,
    f44,
    f45,
    f46,
    f47,
    f48,
    f49,
    f50,
    f51,
    f52,
    f53,
    f54,
    f55,
    f56,
    f57,
    f58,
    f59,
    f60,
    f61,
    f62,
    f63,
    f64,

    // convenience aliases
    backspace = 0x08,
    tab = 0x09,
    esc = 0x1B,
    enter = 0x0A,
    del = 0x7F, // Note del2 has a different value
}

static immutable dstring[Key] keyNames = [
        Key.enter: "Enter",
        Key.backspace: "Backspace",
        Key.tab: "Tab",
        Key.backtab: "Backtab",
        Key.esc: "Esc",
        Key.del2: "Delete2",
        Key.del: "Delete",
        Key.insert: "Insert",
        Key.up: "Up",
        Key.down: "Down",
        Key.left: "Left",
        Key.right: "Right",
        Key.home: "Home",
        Key.end: "End",
        Key.upLeft: "UpLeft",
        Key.upRight: "UpRight",
        Key.downLeft: "DownLeft",
        Key.downRight: "DownRight",
        Key.center: "Center",
        Key.pgDn: "PgDn",
        Key.pgUp: "PgUp",
        Key.clear: "Clear",
        Key.exit: "Exit",
        Key.cancel: "Cancel",
        Key.pause: "Pause",
        Key.print: "Print",
        Key.f1: "F1",
        Key.f2: "F2",
        Key.f3: "F3",
        Key.f4: "F4",
        Key.f5: "F5",
        Key.f6: "F6",
        Key.f7: "F7",
        Key.f8: "F8",
        Key.f9: "F9",
        Key.f10: "F10",
        Key.f11: "F11",
        Key.f12: "F12",
        Key.f13: "F13",
        Key.f14: "F14",
        Key.f15: "F15",
        Key.f16: "F16",
        Key.f17: "F17",
        Key.f18: "F18",
        Key.f19: "F19",
        Key.f20: "F20",
        Key.f21: "F21",
        Key.f22: "F22",
        Key.f23: "F23",
        Key.f24: "F24",
        Key.f25: "F25",
        Key.f26: "F26",
        Key.f27: "F27",
        Key.f28: "F28",
        Key.f29: "F29",
        Key.f30: "F30",
        Key.f31: "F31",
        Key.f32: "F32",
        Key.f33: "F33",
        Key.f34: "F34",
        Key.f35: "F35",
        Key.f36: "F36",
        Key.f37: "F37",
        Key.f38: "F38",
        Key.f39: "F39",
        Key.f40: "F40",
        Key.f41: "F41",
        Key.f42: "F42",
        Key.f43: "F43",
        Key.f44: "F44",
        Key.f45: "F45",
        Key.f46: "F46",
        Key.f47: "F47",
        Key.f48: "F48",
        Key.f49: "F49",
        Key.f50: "F50",
        Key.f51: "F51",
        Key.f52: "F52",
        Key.f53: "F53",
        Key.f54: "F54",
        Key.f55: "F55",
        Key.f56: "F56",
        Key.f57: "F57",
        Key.f58: "F58",
        Key.f59: "F59",
        Key.f60: "F60",
        Key.f61: "F61",
        Key.f62: "F62",
        Key.f63: "F63",
        Key.f64: "F64",
    ];

/**
 * Modifiers are special keys that when combined with other keys
 * change their meaning.
 */
enum Modifiers
{
    none = 0,
    shift = 1 << 0,
    ctrl = 1 << 1,
    alt = 1 << 2,
    meta = 1 << 3,
    hyper = 1 << 4,
}

/**
 * KeyEvent represents a single pressed key, possibly with modifiers.
 */
struct KeyEvent
{
    Key key; /// Key pressed.
    dchar ch; /// Set if key == rune.
    Modifiers mod; /// Any modifiers pressed together.

    dstring toString() const pure
    {
        dstring s = "";
        if (mod & Modifiers.ctrl)
        {
            s ~= "Ctrl-";
        }
        if (mod & Modifiers.shift)
        {
            s ~= "Shift-";
        }
        if (mod & Modifiers.meta)
        {
            s ~= "Meta-";
        }
        if (mod & Modifiers.alt)
        {
            s ~= "Alt-";
        }
        if (mod & Modifiers.hyper)
        {
            s ~= "Hyper-";
        }
        dstring kn = "";
        if (key in keyNames)
        {
            kn = keyNames[key];
        }
        else if (key == Key.graph)
        {
            if (mod == Modifiers.none)
            {
                kn = [ch];
            }
            else if (ch == ' ')
            {
                kn = "Space";
            }
            else
            {
                kn = [ch.toUpper];
            }
        }
        else
        {
            kn = format("Key[%02X]"d, key);
        }

        return s ~ kn;
    }
}
