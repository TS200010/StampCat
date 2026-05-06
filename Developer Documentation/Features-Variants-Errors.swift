//
//  Feature-Variant-etc.swift
//  StampCat
//
//  Created by Anthony Stanners on 30/06/2023.
//

/*
 
COMPACT CODED MACHIN
====================
 
 The objective is to create a coding for all Attributes( Features, Varieties and Errors) of
 Machin Stamps that is  as compact as possible. Given the coding, all of a stamps
 Attributes can be reconstructed.
 
 The format is:
    iiiii.dddddd.ffff.fff.pppp.ee{(nn)}
 
 Where:
 
 iiiii   = Identification (Face Value, Colour, Country) (the revision appended in here too)
 dddddd  = Dates
 ffff    = Features-1
 fff     = features-2
 pppp    = Production Variants
 ee      = Errors
 {(nn)}  = Optional (nn) where nn is version

 ... or alternatively
 iiiii.ffff.fff.pppp.ee(vn)
 <value><Colour><Country> ffff.fff.pppp.eee
 ... etc
 
All encodings employ numbers of base 64 (Note this is ***NOT*** Base24 binary-ASCII encoding)
Each character is 64 bits.
The encoding uses following symbols [0-9][A-Z][a-z]+*.
 
EG "1/2P GREEN +fG5.*2fg.we" or "A2i09+fG5*2fgwe" or "A2i09.+fG5.*2fg.we" etc
 
IDENTIFICATION
==============
o As face value and colour two features are always used as the first discriminatory
 factors in identifying Machins, they are  called out specifically to make the
 recognition tree managable and swift.
    COUNTRY
    FACE VALUE
    COLOUR
    VERSION

Encoded as:-
 Bit    0-1:    Denomination
 Bit    2:      Currency
 Bits   3-13:   FaceValue
   Bit  0:      HalfPenny
   Bits 1-10:   Value in pence (for lsd this is old pennies, for decimal this is new pennies
                ... or NVI/SI Coding
 Bits   14-16:  Country
 Bits   17-25:  Colour
 Bits   26-30:  Version
 
DATES
=====
 Bits   0-5     Issue Day
 Bits   6-9     Issue Month
 Bits   10-21   Issue Year (Measured from 1950)
 Bits   22-27   Withdrawal Day
 Bits   28-31   Withdrawal Month
 Bits   32-42   Withdrawal Year (Measured from 1950)
 
FEATURES
========
o A Feature is an Attribute specified or otherwise determined by the Post Office.
  Features require a minimum  of the following number of bits.
 
o First group will be mandatory so no need to capture Unset
  These fit in 24 bits ie 4 x 64-Chars
    GUM                             3 bits
    PAPER                           4 bits Needs some work on the enum
    PH LAYOUT                       3 bits
    PH TYPE                         3 bits
    PH WIDTH                        3 bits
    PRINTER                         4 bits
    PRINTING METHOD                 4 bits

o The next group is not mandatory
  These fit in 13 bits so 3 x 64-chars
    SIZE                            4 bits
    PERFORATIONS                    3 bits
    SECURITY CODE                   2 bits
    BACK PRINT                      2 bits
    ELLIPTAL PERF TYPE              2 bits

o We need 7 x 64-chars which I do not like but there is no alternative
 
PRODUCTION VARIANTS
===================
o Variants are intentional production differencies that still meet that specified by the PO
  and are determinable by examining a stamp
    17-PIN PERFORATIONS             2 bit
    DIRECTION OF PRINT              2 bits
    FONT                            2 bit
    HEAD TYPE                       2 bits
    PERF EDGES                      8 bits
    PERFORATOR ( Kampf etc )        2 bit
    PHOSPHOR SCREEN                 2 bits
    REGIONAL SYMBOL TYPE            2 bit
    SCREENED VALUES                 2 bit
    VALUE POSITION HORIZONTAL       2 bits
    VALUE POSITION VERTICAL         2 bits
    VALUE THICKNESS                 2 bit
 
o TOTAL 30 bits: 5 x 64-chars
 
ERRORS
======
o Errors are unintentional differences by either the Post Office or the Printer.
  These are random and theoreticaly could occur on just a few or on many stamps.
  Not all are known!
  In some cases different "varieties" of an error occur. (EG displaced Phosphor
  in different places. These "varieties" within "Errors" are not encoded (at least
  not at preset!)
    MISSING PHOSPHOR *              1 bit
    IMPERFORATE *                   1 bit
    DISPLACED PHOSPHOR *            1 bit
    MINOR CONSTANT FLAW *           1 bit
 
 TOTAL 4 bits

 
SOURCE VARIETIES
================
SOURCE TYPE
 
 */

