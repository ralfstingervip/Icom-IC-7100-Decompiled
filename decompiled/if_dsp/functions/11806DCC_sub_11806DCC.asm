; ============================================================================
; Function: sub_11806DCC
; Address:  0x11806DCC - 0x11807338 (size=1388 bytes, chunks=1)
; Callees (2):
;   -> 0x118068CC (sub_118068CC) [Code_Near_Call]
;   -> 0x11806628 (sub_11806628) [Code_Near_Call]
; ============================================================================

sub_11806DCC:
  ; XREF IN: 0x11816920(Data_Offset), 0x1182B6D0(Data_Offset)
  11806DCC  7735                      STW     .D2    B10, *B15--(8)
  11806DCE  F731                      STW     .D2    B3, *B15--(8)
  11806DD0  F4943C05                  STW     .D2    A10, *B15--(10h)
  11806DD4  DA1F1002                  MV      .L2X   A4, B4
  11806DD8  28083005                  MVK     .S1    6010h, A10
  11806DDC  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11806DE0  E8C00805                  MVKH    .S1    11810000h, A10  ; XREF OUT: 0x11816010:unk_11816010
  11806DE4  6402A801                  LDW     .D1    *A10, A3
  11806DE8  2A543605                  MVK     .S2    6CA8h, B10
  11806DEC  EAC00805                  MVKH    .S2    11810000h, B10  ; XREF OUT: 0x11816CA8:unk_11816CA8
  11806DF0  00200000                  NOP            2
  11806DF4  F402A801                  STW     .D2    A3, *B10
  11806DF8  2A088002                  MVK     .S2    10h, B5
  11806DFC  FA529504                  SUB     .L2X   A10, B5, B9
  11806E00  F6822402                  STW     .D2    B4, *B9(10h)
  11806E04  08188E01                  EXTU    .S1    A3, 16, 24, A3
  11806E08  0A181202                  EXTU    .S2    B4, 16, 24, B4
  11806E0C  C199                      SUB     .L2X   B4, A3, B4
  11806E0E  0BE6                      SHL     .S2    B4, 8, B0
  11806E10  20A11C32            [!B0] BNOP    .S1    loc_11807238, 5  ; XREF OUT: 0x11807238:loc_11807238
  11806E14  2AF00002                  MVK     .S2    1E0h, B4
  11806E18  7E050002                  STW     .D2    B4, *B14(14h)  ; XREF OUT: 0x1182D51C:dword_1182D51C
  11806E1C  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11806E20  E6022402                  LDW     .D2    *B9, B4
  11806E24  CA059402                  CLR     .S2    B5, 0, 5, B5
  11806E28  00400000                  NOP            3
  11806E2C  0B5F1203                  EXTU    .S2    B4, 18, 31, B6
  11806E30  A0799101          ||      SHRU    .S1X   B4, 0Bh, A3
  11806E34  FACF1402                  OR      .L2    B6, B5, B4
  11806E38  584F8C01                  AND     .L1    2, A3, A3
  11806E3C  F87F9001                  OR      .L1X   A3, B4, A3
  11806E40  08188F01                  EXTU    .S1    A3, 24, 24, A3
  11806E44  9051FF0F                  B       .S1    sub_118068CC  ; XREF OUT: 0x118068CC:sub_118068CC
  11806E48  B482BC01                  STB     .D2    A3, *B15(4)
  11806E4C  62418501                  ADDKPC  .S2    loc_11806E54, B3, 2  ; XREF OUT: 0x11806E54:loc_11806E54
  11806E50  58903C02                  ADD     .L1X   4, B15, A4
loc_11806E54:
  ; XREF IN: 0x11806E4C(Code_Near_Jump)
  11806E54  E6822402                  LDW     .D2    *B9(10h), B4
  11806E58  2A5AEF02                  MVK     .S2    0FFFFDEB4h, B5
  11806E5C  28088001                  MVK     .S1    10h, A3
  11806E60  6AC18802                  MVKH    .S2    11820000h, B5  ; XREF OUT: 0x1182DEB4:off_1182DEB4
  11806E64  00000000                  NOP
  11806E68  0A181202                  EXTU    .S2    B4, 16, 24, B4
  11806E6C  FA990C00                  CMPGTU  .L2X   B4, A3, B0
  11806E70  21810820            [B0]  BNOP    .S1    loc_11806E80, 4  ; XREF OUT: 0x11806E80:loc_11806E80
  11806E74  E68A1432          ||[!B0] LDW     .D2    *B5[B4], B4
  11806E78  62031030            [!B0] B       .S2    B4  ; XREF OUT: 0x11806E80:loc_11806E80, 0x11806ECC:loc_11806ECC, 0x11806F14:loc_11806F14, 0x11806F5C:loc_11806F5C
  11806E7C  00800000                  NOP            5
loc_11806E80:
  ; XREF IN: 0x11806E70(Code_Near_Jump), 0x11806E78(Code_Near_Jump), 0x1182DECC(Data_Offset), 0x1182DED0(Data_Offset), 0x1182DED4(Data_Offset), 0x1182DED8(Data_Offset), 0x1182DEEC(Data_Offset)
  11806E80  285ACA01                  MVK     .S1    0FFFF94B4h, A3
  11806E84  68C08801                  MVKH    .S1    11800000h, A3  ; XREF OUT: 0x118094B4:sub_118094B4
  11806E88  7C6B8001                  STW     .D2    A3, *B14(1ACh)  ; XREF OUT: 0x1182D6B4:off_1182D6B4
  11806E8C  2A1E0002                  MVK     .S2    3Ch, B4
  11806E90  7EA10002                  STW     .D2    B4, *B14(284h)  ; XREF OUT: 0x1182D78C:dword_1182D78C
  11806E94  2AD22702                  MVK     .S2    4FA4h, B4
  11806E98  6AC00802                  MVKH    .S2    11800000h, B4  ; XREF OUT: 0x11804FA4:sub_11804FA4
  11806E9C  7E9F0002                  STW     .D2    B4, *B14(27Ch)  ; XREF OUT: 0x1182D784:off_1182D784
  11806EA0  2852CA01                  MVK     .S1    0FFFF94A4h, A3
  11806EA4  68C08801                  MVKH    .S1    11800000h, A3  ; XREF OUT: 0x118094A4:sub_118094A4
  11806EA8  7C288001                  STW     .D2    A3, *B14(0A0h)  ; XREF OUT: 0x1182D5A8:off_1182D5A8
  11806EAC  5AA30002                  MVK     .L2    0, B4
  11806EB0  7E0E0002                  STW     .D2    B4, *B14(38h)  ; XREF OUT: 0x1182D540:dword_1182D540
  11806EB4  10F1FE0F                  B       .S1    sub_11806628  ; XREF OUT: 0x11806628:sub_11806628
  11806EB8  62818701                  ADDKPC  .S2    loc_11806EBC, B3, 4  ; XREF OUT: 0x11806EBC:loc_11806EBC
loc_11806EBC:
  ; XREF IN: 0x11806EB8(Code_Near_Jump)
  11806EBC  2A856B02                  MVK     .S2    0FFFFD70Ah, B4
  11806EC0  EAD11D02                  MVKH    .S2    3BA30000h, B4
  11806EC4  7E690002                  STW     .D2    B4, *B14(1A4h)  ; XREF OUT: 0x1182D6AC:dword_1182D6AC
  11806EC8  20A1DE00                  BNOP    .S1    loc_11807238, 5  ; XREF OUT: 0x11807238:loc_11807238
loc_11806ECC:
  ; XREF IN: 0x11806E78(Code_Near_Jump), 0x1182DEF4(Data_Offset)
  11806ECC  28C49501                  MVK     .S1    2B88h, A3
  11806ED0  68C08801                  MVKH    .S1    11800000h, A3  ; XREF OUT: 0x11802B88:sub_11802B88
  11806ED4  7C6B8001                  STW     .D2    A3, *B14(1ACh)  ; XREF OUT: 0x1182D6B4:off_1182D6B4
  11806ED8  2A1E0002                  MVK     .S2    3Ch, B4
  11806EDC  7EA10002                  STW     .D2    B4, *B14(284h)  ; XREF OUT: 0x1182D78C:dword_1182D78C
  11806EE0  2AD22702                  MVK     .S2    4FA4h, B4
  11806EE4  6AC00802                  MVKH    .S2    11800000h, B4  ; XREF OUT: 0x11804FA4:sub_11804FA4
  11806EE8  7E9F0002                  STW     .D2    B4, *B14(27Ch)  ; XREF OUT: 0x1182D784:off_1182D784
  11806EEC  2852CA01                  MVK     .S1    0FFFF94A4h, A3
  11806EF0  68C08801                  MVKH    .S1    11800000h, A3  ; XREF OUT: 0x118094A4:sub_118094A4
  11806EF4  7C288001                  STW     .D2    A3, *B14(0A0h)  ; XREF OUT: 0x1182D5A8:off_1182D5A8
  11806EF8  5AA30002                  MVK     .L2    0, B4
  11806EFC  7E0E0002                  STW     .D2    B4, *B14(38h)  ; XREF OUT: 0x1182D540:dword_1182D540
  11806F00  12E5FE1F                  CALLP   .S2    sub_11806628, B3  ; XREF OUT: 0x11806628:sub_11806628
  11806F04  2A856B02                  MVK     .S2    0FFFFD70Ah, B4
  11806F08  EAD11D02                  MVKH    .S2    3BA30000h, B4
  11806F0C  7E690002                  STW     .D2    B4, *B14(1A4h)  ; XREF OUT: 0x1182D6AC:dword_1182D6AC
  11806F10  20A1CE00                  BNOP    .S1    loc_11807238, 5  ; XREF OUT: 0x11807238:loc_11807238
loc_11806F14:
  ; XREF IN: 0x11806E78(Code_Near_Jump), 0x1182DEF0(Data_Offset)
  11806F14  28489401                  MVK     .S1    2890h, A3
  11806F18  68C08801                  MVKH    .S1    11800000h, A3  ; XREF OUT: 0x11802890:sub_11802890
  11806F1C  7C6B8001                  STW     .D2    A3, *B14(1ACh)  ; XREF OUT: 0x1182D6B4:off_1182D6B4
  11806F20  2A1E0002                  MVK     .S2    3Ch, B4
  11806F24  7EA10002                  STW     .D2    B4, *B14(284h)  ; XREF OUT: 0x1182D78C:dword_1182D78C
  11806F28  2AD22702                  MVK     .S2    4FA4h, B4
  11806F2C  6AC00802                  MVKH    .S2    11800000h, B4  ; XREF OUT: 0x11804FA4:sub_11804FA4
  11806F30  7E9F0002                  STW     .D2    B4, *B14(27Ch)  ; XREF OUT: 0x1182D784:off_1182D784
  11806F34  2852CA01                  MVK     .S1    0FFFF94A4h, A3
  11806F38  68C08801                  MVKH    .S1    11800000h, A3  ; XREF OUT: 0x118094A4:sub_118094A4
  11806F3C  7C288001                  STW     .D2    A3, *B14(0A0h)  ; XREF OUT: 0x1182D5A8:off_1182D5A8
  11806F40  5AA30002                  MVK     .L2    0, B4
  11806F44  7E0E0002                  STW     .D2    B4, *B14(38h)  ; XREF OUT: 0x1182D540:dword_1182D540
  11806F48  12DDFE1F                  CALLP   .S2    sub_11806628, B3  ; XREF OUT: 0x11806628:sub_11806628
  11806F4C  2A856B02                  MVK     .S2    0FFFFD70Ah, B4
  11806F50  EAD11D02                  MVKH    .S2    3BA30000h, B4
  11806F54  7E690002                  STW     .D2    B4, *B14(1A4h)  ; XREF OUT: 0x1182D6AC:dword_1182D6AC
  11806F58  20A1BE00                  BNOP    .S1    loc_11807238, 5  ; XREF OUT: 0x11807238:loc_11807238
loc_11806F5C:
  ; XREF IN: 0x11806E78(Code_Near_Jump), 0x1182DEE8(Data_Offset)
  11806F5C  28C49501                  MVK     .S1    2B88h, A3
  11806F60  68C08801                  MVKH    .S1    11800000h, A3  ; XREF OUT: 0x11802B88:sub_11802B88
  11806F64  7C6B8001                  STW     .D2    A3, *B14(1ACh)  ; XREF OUT: 0x1182D6B4:off_1182D6B4
  11806F68  2A1E0002                  MVK     .S2    3Ch, B4
  11806F6C  7EA10002                  STW     .D2    B4, *B14(284h)  ; XREF OUT: 0x1182D78C:dword_1182D78C
  11806F70  2AD22702                  MVK     .S2    4FA4h, B4
  11806F74  6AC00802                  MVKH    .S2    11800000h, B4  ; XREF OUT: 0x11804FA4:sub_11804FA4
  11806F78  7E9F0002                  STW     .D2    B4, *B14(27Ch)  ; XREF OUT: 0x1182D784:off_1182D784
  11806F7C  2852CA01                  MVK     .S1    0FFFF94A4h, A3
  11806F80  68C08801                  MVKH    .S1    11800000h, A3  ; XREF OUT: 0x118094A4:sub_118094A4
  11806F84  7C288001                  STW     .D2    A3, *B14(0A0h)  ; XREF OUT: 0x1182D5A8:off_1182D5A8
  11806F88  5AA30002                  MVK     .L2    0, B4
  11806F8C  7E0E0002                  STW     .D2    B4, *B14(38h)  ; XREF OUT: 0x1182D540:dword_1182D540
  11806F90  12D5FE1F                  CALLP   .S2    sub_11806628, B3  ; XREF OUT: 0x11806628:sub_11806628
  11806F94  2A856B02                  MVK     .S2    0FFFFD70Ah, B4
  11806F98  EAD11D02                  MVKH    .S2    3BA30000h, B4
  11806F9C  7E690002                  STW     .D2    B4, *B14(1A4h)  ; XREF OUT: 0x1182D6AC:dword_1182D6AC
  11806FA0  20A1A600                  BNOP    .S1    loc_11807238, 5  ; XREF OUT: 0x11807238:loc_11807238
loc_11806FA4:
  ; XREF IN: 0x11806E78(Code_Near_Jump), 0x1182DEE4(Data_Offset)
  11806FA4  28C49501                  MVK     .S1    2B88h, A3
  11806FA8  68C08801                  MVKH    .S1    11800000h, A3  ; XREF OUT: 0x11802B88:sub_11802B88
  11806FAC  7C6B8001                  STW     .D2    A3, *B14(1ACh)  ; XREF OUT: 0x1182D6B4:off_1182D6B4
  11806FB0  2A1E0002                  MVK     .S2    3Ch, B4
  11806FB4  7EA10002                  STW     .D2    B4, *B14(284h)  ; XREF OUT: 0x1182D78C:dword_1182D78C
  11806FB8  2AD22702                  MVK     .S2    4FA4h, B4
  11806FBC  6AC00802                  MVKH    .S2    11800000h, B4  ; XREF OUT: 0x11804FA4:sub_11804FA4
  11806FC0  7E9F0002                  STW     .D2    B4, *B14(27Ch)  ; XREF OUT: 0x1182D784:off_1182D784
  11806FC4  2852CA01                  MVK     .S1    0FFFF94A4h, A3
  11806FC8  68C08801                  MVKH    .S1    11800000h, A3  ; XREF OUT: 0x118094A4:sub_118094A4
  11806FCC  7C288001                  STW     .D2    A3, *B14(0A0h)  ; XREF OUT: 0x1182D5A8:off_1182D5A8
  11806FD0  5AA30002                  MVK     .L2    0, B4
  11806FD4  7E0E0002                  STW     .D2    B4, *B14(38h)  ; XREF OUT: 0x1182D540:dword_1182D540
  11806FD8  12CDFE1F                  CALLP   .S2    sub_11806628, B3  ; XREF OUT: 0x11806628:sub_11806628
  11806FDC  2A856B02                  MVK     .S2    0FFFFD70Ah, B4
  11806FE0  EAD11D02                  MVKH    .S2    3BA30000h, B4
  11806FE4  7E690002                  STW     .D2    B4, *B14(1A4h)  ; XREF OUT: 0x1182D6AC:dword_1182D6AC
  11806FE8  20A19600                  BNOP    .S1    loc_11807238, 5  ; XREF OUT: 0x11807238:loc_11807238
loc_11806FEC:
  ; XREF IN: 0x11806E78(Code_Near_Jump), 0x1182DEE0(Data_Offset)
  11806FEC  28C49501                  MVK     .S1    2B88h, A3
  11806FF0  68C08801                  MVKH    .S1    11800000h, A3  ; XREF OUT: 0x11802B88:sub_11802B88
  11806FF4  7C6B8001                  STW     .D2    A3, *B14(1ACh)  ; XREF OUT: 0x1182D6B4:off_1182D6B4
  11806FF8  2A1E0002                  MVK     .S2    3Ch, B4
  11806FFC  7EA10002                  STW     .D2    B4, *B14(284h)  ; XREF OUT: 0x1182D78C:dword_1182D78C
  11807000  2AD22702                  MVK     .S2    4FA4h, B4
  11807004  6AC00802                  MVKH    .S2    11800000h, B4  ; XREF OUT: 0x11804FA4:sub_11804FA4
  11807008  7E9F0002                  STW     .D2    B4, *B14(27Ch)  ; XREF OUT: 0x1182D784:off_1182D784
  1180700C  2852CA01                  MVK     .S1    0FFFF94A4h, A3
  11807010  68C08801                  MVKH    .S1    11800000h, A3  ; XREF OUT: 0x118094A4:sub_118094A4
  11807014  7C288001                  STW     .D2    A3, *B14(0A0h)  ; XREF OUT: 0x1182D5A8:off_1182D5A8
  11807018  5AA30002                  MVK     .L2    0, B4
  1180701C  7E0E0002                  STW     .D2    B4, *B14(38h)  ; XREF OUT: 0x1182D540:dword_1182D540
  11807020  12C1FE1F                  CALLP   .S2    sub_11806628, B3  ; XREF OUT: 0x11806628:sub_11806628
  11807024  2A856B02                  MVK     .S2    0FFFFD70Ah, B4
  11807028  EAD11D02                  MVKH    .S2    3BA30000h, B4
  1180702C  7E690002                  STW     .D2    B4, *B14(1A4h)  ; XREF OUT: 0x1182D6AC:dword_1182D6AC
  11807030  20A18600                  BNOP    .S1    loc_11807238, 5  ; XREF OUT: 0x11807238:loc_11807238
loc_11807034:
  ; XREF IN: 0x11806E78(Code_Near_Jump), 0x1182DEDC(Data_Offset)
  11807034  28C89201                  MVK     .S1    2590h, A3
  11807038  68C08801                  MVKH    .S1    11800000h, A3  ; XREF OUT: 0x11802590:sub_11802590
  1180703C  7C6B8001                  STW     .D2    A3, *B14(1ACh)  ; XREF OUT: 0x1182D6B4:off_1182D6B4
  11807040  2A1E0002                  MVK     .S2    3Ch, B4
  11807044  7EA10002                  STW     .D2    B4, *B14(284h)  ; XREF OUT: 0x1182D78C:dword_1182D78C
  11807048  2AD22702                  MVK     .S2    4FA4h, B4
  1180704C  6AC00802                  MVKH    .S2    11800000h, B4  ; XREF OUT: 0x11804FA4:sub_11804FA4
  11807050  7E9F0002                  STW     .D2    B4, *B14(27Ch)  ; XREF OUT: 0x1182D784:off_1182D784
  11807054  2852CA01                  MVK     .S1    0FFFF94A4h, A3
  11807058  68C08801                  MVKH    .S1    11800000h, A3  ; XREF OUT: 0x118094A4:sub_118094A4
  1180705C  7C288001                  STW     .D2    A3, *B14(0A0h)  ; XREF OUT: 0x1182D5A8:off_1182D5A8
  11807060  5AA30402                  MVK     .L2    1, B4
  11807064  7E0E0002                  STW     .D2    B4, *B14(38h)  ; XREF OUT: 0x1182D540:dword_1182D540
  11807068  12B9FE1F                  CALLP   .S2    sub_11806628, B3  ; XREF OUT: 0x11806628:sub_11806628
  1180706C  2A856B02                  MVK     .S2    0FFFFD70Ah, B4
  11807070  EAD11D02                  MVKH    .S2    3BA30000h, B4
  11807074  7E690002                  STW     .D2    B4, *B14(1A4h)  ; XREF OUT: 0x1182D6AC:dword_1182D6AC
  11807078  20A17600                  BNOP    .S1    loc_11807238, 5  ; XREF OUT: 0x11807238:loc_11807238
loc_1180707C:
  ; XREF IN: 0x11806E78(Code_Near_Jump), 0x1182DEC8(Data_Offset)
  1180707C  285ACA01                  MVK     .S1    0FFFF94B4h, A3
  11807080  68C08801                  MVKH    .S1    11800000h, A3  ; XREF OUT: 0x118094B4:sub_118094B4
  11807084  7C6B8001                  STW     .D2    A3, *B14(1ACh)  ; XREF OUT: 0x1182D6B4:off_1182D6B4
  11807088  2A1E0002                  MVK     .S2    3Ch, B4
  1180708C  7EA10002                  STW     .D2    B4, *B14(284h)  ; XREF OUT: 0x1182D78C:dword_1182D78C
  11807090  2AD22702                  MVK     .S2    4FA4h, B4
  11807094  6AC00802                  MVKH    .S2    11800000h, B4  ; XREF OUT: 0x11804FA4:sub_11804FA4
  11807098  7E9F0002                  STW     .D2    B4, *B14(27Ch)  ; XREF OUT: 0x1182D784:off_1182D784
  1180709C  28E69101                  MVK     .S1    23CCh, A3
  118070A0  68C08801                  MVKH    .S1    11800000h, A3  ; XREF OUT: 0x118023CC:sub_118023CC
  118070A4  7C288001                  STW     .D2    A3, *B14(0A0h)  ; XREF OUT: 0x1182D5A8:off_1182D5A8
  118070A8  5AA30002                  MVK     .L2    0, B4
  118070AC  7E0E0002                  STW     .D2    B4, *B14(38h)  ; XREF OUT: 0x1182D540:dword_1182D540
  118070B0  12B1FE1F                  CALLP   .S2    sub_11806628, B3  ; XREF OUT: 0x11806628:sub_11806628
  118070B4  2A856B02                  MVK     .S2    0FFFFD70Ah, B4
  118070B8  EAD11D02                  MVKH    .S2    3BA30000h, B4
  118070BC  7E690002                  STW     .D2    B4, *B14(1A4h)  ; XREF OUT: 0x1182D6AC:dword_1182D6AC
  118070C0  20A15E00                  BNOP    .S1    loc_11807238, 5  ; XREF OUT: 0x11807238:loc_11807238
loc_118070C4:
  ; XREF IN: 0x11806E78(Code_Near_Jump), 0x1182DEC4(Data_Offset)
  118070C4  285ACA01                  MVK     .S1    0FFFF94B4h, A3
  118070C8  68C08801                  MVKH    .S1    11800000h, A3  ; XREF OUT: 0x118094B4:sub_118094B4
  118070CC  7C6B8001                  STW     .D2    A3, *B14(1ACh)  ; XREF OUT: 0x1182D6B4:off_1182D6B4
  118070D0  2A1E0002                  MVK     .S2    3Ch, B4
  118070D4  7EA10002                  STW     .D2    B4, *B14(284h)  ; XREF OUT: 0x1182D78C:dword_1182D78C
  118070D8  2AD22702                  MVK     .S2    4FA4h, B4
  118070DC  6AC00802                  MVKH    .S2    11800000h, B4  ; XREF OUT: 0x11804FA4:sub_11804FA4
  118070E0  7E9F0002                  STW     .D2    B4, *B14(27Ch)  ; XREF OUT: 0x1182D784:off_1182D784
  118070E4  28E69101                  MVK     .S1    23CCh, A3
  118070E8  68C08801                  MVKH    .S1    11800000h, A3  ; XREF OUT: 0x118023CC:sub_118023CC
  118070EC  7C288001                  STW     .D2    A3, *B14(0A0h)  ; XREF OUT: 0x1182D5A8:off_1182D5A8
  118070F0  5AA30002                  MVK     .L2    0, B4
  118070F4  7E0E0002                  STW     .D2    B4, *B14(38h)  ; XREF OUT: 0x1182D540:dword_1182D540
  118070F8  12A9FE1F                  CALLP   .S2    sub_11806628, B3  ; XREF OUT: 0x11806628:sub_11806628
  118070FC  2A856B02                  MVK     .S2    0FFFFD70Ah, B4
  11807100  EAD11D02                  MVKH    .S2    3BA30000h, B4
  11807104  7E690002                  STW     .D2    B4, *B14(1A4h)  ; XREF OUT: 0x1182D6AC:dword_1182D6AC
  11807108  20A14E00                  BNOP    .S1    loc_11807238, 5  ; XREF OUT: 0x11807238:loc_11807238
loc_1180710C:
  ; XREF IN: 0x11806E78(Code_Near_Jump), 0x1182DEC0(Data_Offset)
  1180710C  285ACA01                  MVK     .S1    0FFFF94B4h, A3
  11807110  68C08801                  MVKH    .S1    11800000h, A3  ; XREF OUT: 0x118094B4:sub_118094B4
  11807114  7C6B8001                  STW     .D2    A3, *B14(1ACh)  ; XREF OUT: 0x1182D6B4:off_1182D6B4
  11807118  2A1E0002                  MVK     .S2    3Ch, B4
  1180711C  7EA10002                  STW     .D2    B4, *B14(284h)  ; XREF OUT: 0x1182D78C:dword_1182D78C
  11807120  2AD22702                  MVK     .S2    4FA4h, B4
  11807124  6AC00802                  MVKH    .S2    11800000h, B4  ; XREF OUT: 0x11804FA4:sub_11804FA4
  11807128  7E9F0002                  STW     .D2    B4, *B14(27Ch)  ; XREF OUT: 0x1182D784:off_1182D784
  1180712C  2852CA01                  MVK     .S1    0FFFF94A4h, A3
  11807130  68C08801                  MVKH    .S1    11800000h, A3  ; XREF OUT: 0x118094A4:sub_118094A4
  11807134  7C288001                  STW     .D2    A3, *B14(0A0h)  ; XREF OUT: 0x1182D5A8:off_1182D5A8
  11807138  5AA30002                  MVK     .L2    0, B4
  1180713C  7E0E0002                  STW     .D2    B4, *B14(38h)  ; XREF OUT: 0x1182D540:dword_1182D540
  11807140  129DFE1F                  CALLP   .S2    sub_11806628, B3  ; XREF OUT: 0x11806628:sub_11806628
  11807144  5AA30002                  MVK     .L2    0, B4
  11807148  7E050002                  STW     .D2    B4, *B14(14h)  ; XREF OUT: 0x1182D51C:dword_1182D51C
  1180714C  2A856B02                  MVK     .S2    0FFFFD70Ah, B4
  11807150  EAD11D02                  MVKH    .S2    3BA30000h, B4
  11807154  7E690002                  STW     .D2    B4, *B14(1A4h)  ; XREF OUT: 0x1182D6AC:dword_1182D6AC
  11807158  20A13E00                  BNOP    .S1    loc_11807238, 5  ; XREF OUT: 0x11807238:loc_11807238
loc_1180715C:
  ; XREF IN: 0x11806E78(Code_Near_Jump), 0x1182DEBC(Data_Offset)
  1180715C  285ACA01                  MVK     .S1    0FFFF94B4h, A3
  11807160  68C08801                  MVKH    .S1    11800000h, A3  ; XREF OUT: 0x118094B4:sub_118094B4
  11807164  7C6B8001                  STW     .D2    A3, *B14(1ACh)  ; XREF OUT: 0x1182D6B4:off_1182D6B4
  11807168  2A1E0002                  MVK     .S2    3Ch, B4
  1180716C  7EA10002                  STW     .D2    B4, *B14(284h)  ; XREF OUT: 0x1182D78C:dword_1182D78C
  11807170  2AD22702                  MVK     .S2    4FA4h, B4
  11807174  6AC00802                  MVKH    .S2    11800000h, B4  ; XREF OUT: 0x11804FA4:sub_11804FA4
  11807178  7E9F0002                  STW     .D2    B4, *B14(27Ch)  ; XREF OUT: 0x1182D784:off_1182D784
  1180717C  2852CA01                  MVK     .S1    0FFFF94A4h, A3
  11807180  68C08801                  MVKH    .S1    11800000h, A3  ; XREF OUT: 0x118094A4:sub_118094A4
  11807184  7C288001                  STW     .D2    A3, *B14(0A0h)  ; XREF OUT: 0x1182D5A8:off_1182D5A8
  11807188  5AA30002                  MVK     .L2    0, B4
  1180718C  7E0E0002                  STW     .D2    B4, *B14(38h)  ; XREF OUT: 0x1182D540:dword_1182D540
  11807190  1295FE1F                  CALLP   .S2    sub_11806628, B3  ; XREF OUT: 0x11806628:sub_11806628
  11807194  5AA30002                  MVK     .L2    0, B4
  11807198  7E050002                  STW     .D2    B4, *B14(14h)  ; XREF OUT: 0x1182D51C:dword_1182D51C
  1180719C  2A856B02                  MVK     .S2    0FFFFD70Ah, B4
  118071A0  EAD11D02                  MVKH    .S2    3BA30000h, B4
  118071A4  7E690002                  STW     .D2    B4, *B14(1A4h)  ; XREF OUT: 0x1182D6AC:dword_1182D6AC
  118071A8  20A12600                  BNOP    .S1    loc_11807238, 5  ; XREF OUT: 0x11807238:loc_11807238
loc_118071AC:
  ; XREF IN: 0x11806E78(Code_Near_Jump), 0x1182DEB8(Data_Offset)
  118071AC  285ACA01                  MVK     .S1    0FFFF94B4h, A3
  118071B0  68C08801                  MVKH    .S1    11800000h, A3  ; XREF OUT: 0x118094B4:sub_118094B4
  118071B4  7C6B8001                  STW     .D2    A3, *B14(1ACh)  ; XREF OUT: 0x1182D6B4:off_1182D6B4
  118071B8  2A1E0002                  MVK     .S2    3Ch, B4
  118071BC  7EA10002                  STW     .D2    B4, *B14(284h)  ; XREF OUT: 0x1182D78C:dword_1182D78C
  118071C0  2AD22702                  MVK     .S2    4FA4h, B4
  118071C4  6AC00802                  MVKH    .S2    11800000h, B4  ; XREF OUT: 0x11804FA4:sub_11804FA4
  118071C8  7E9F0002                  STW     .D2    B4, *B14(27Ch)  ; XREF OUT: 0x1182D784:off_1182D784
  118071CC  2852CA01                  MVK     .S1    0FFFF94A4h, A3
  118071D0  68C08801                  MVKH    .S1    11800000h, A3  ; XREF OUT: 0x118094A4:sub_118094A4
  118071D4  7C288001                  STW     .D2    A3, *B14(0A0h)  ; XREF OUT: 0x1182D5A8:off_1182D5A8
  118071D8  5AA30002                  MVK     .L2    0, B4
  118071DC  7E0E0002                  STW     .D2    B4, *B14(38h)  ; XREF OUT: 0x1182D540:dword_1182D540
  118071E0  1289FE1F                  CALLP   .S2    sub_11806628, B3  ; XREF OUT: 0x11806628:sub_11806628
  118071E4  2A856B02                  MVK     .S2    0FFFFD70Ah, B4
  118071E8  EAD11D02                  MVKH    .S2    3BA30000h, B4
  118071EC  7E690002                  STW     .D2    B4, *B14(1A4h)  ; XREF OUT: 0x1182D6AC:dword_1182D6AC
  118071F0  20A11600                  BNOP    .S1    loc_11807238, 5  ; XREF OUT: 0x11807238:loc_11807238
loc_118071F4:
  ; XREF IN: 0x11806E78(Code_Near_Jump), 0x1182DEB4(Data_Offset)
  118071F4  285ACA01                  MVK     .S1    0FFFF94B4h, A3
  118071F8  68C08801                  MVKH    .S1    11800000h, A3  ; XREF OUT: 0x118094B4:sub_118094B4
  118071FC  7C6B8001                  STW     .D2    A3, *B14(1ACh)  ; XREF OUT: 0x1182D6B4:off_1182D6B4
  11807200  2A1E0002                  MVK     .S2    3Ch, B4
  11807204  7EA10002                  STW     .D2    B4, *B14(284h)  ; XREF OUT: 0x1182D78C:dword_1182D78C
  11807208  2AD22702                  MVK     .S2    4FA4h, B4
  1180720C  6AC00802                  MVKH    .S2    11800000h, B4  ; XREF OUT: 0x11804FA4:sub_11804FA4
  11807210  7E9F0002                  STW     .D2    B4, *B14(27Ch)  ; XREF OUT: 0x1182D784:off_1182D784
  11807214  2852CA01                  MVK     .S1    0FFFF94A4h, A3
  11807218  68C08801                  MVKH    .S1    11800000h, A3  ; XREF OUT: 0x118094A4:sub_118094A4
  1180721C  7C288001                  STW     .D2    A3, *B14(0A0h)  ; XREF OUT: 0x1182D5A8:off_1182D5A8
  11807220  5AA30002                  MVK     .L2    0, B4
  11807224  7E0E0002                  STW     .D2    B4, *B14(38h)  ; XREF OUT: 0x1182D540:dword_1182D540
  11807228  1281FE1F                  CALLP   .S2    sub_11806628, B3  ; XREF OUT: 0x11806628:sub_11806628
  1180722C  2A856B02                  MVK     .S2    0FFFFD70Ah, B4
  11807230  EAD11D02                  MVKH    .S2    3BA30000h, B4
  11807234  7E690002                  STW     .D2    B4, *B14(1A4h)  ; XREF OUT: 0x1182D6AC:dword_1182D6AC
loc_11807238:
  ; XREF IN: 0x11806E10(Code_Near_Jump), 0x11806EC8(Code_Near_Jump), 0x11806F10(Code_Near_Jump), 0x11806F58(Code_Near_Jump), 0x11806FA0(Code_Near_Jump), 0x11806FE8(Code_Near_Jump), 0x11807030(Code_Near_Jump), 0x11807078(Code_Near_Jump), ... (+5)
  11807238  6502A801                  LDW     .D1    *A10, A3
  1180723C  E6022802          ||      LDW     .D2    *B10, B4
  11807240  1212                      MVK     .S1    16, A4
  11807242  6E4C                      NOP            3
  11807244  09188D01                  EXTU    .S1    A3, 8, 24, A3
  11807248  0A181102          ||      EXTU    .S2    B4, 8, 24, B4
  1180724C  686E                      CMPGTU  .L1    A3, A4, A0
  1180724E  E995                      CMPEQ   .L2X   B4, A3, B0
  11807250  911D0020            [B0]  B       .S1    loc_1180732C  ; XREF OUT: 0x1180732C:loc_1180732C
  11807254  6688              ||[B0]  MVK     .L1    0, A0
  11807256  AA85                [A0]  BNOP    .S1    loc_1180726C, 4  ; XREF OUT: 0x1180726C:loc_1180726C
  11807258  287C6FD2            [!A0] MVK     .S1    0FFFFDEF8h, A4
  1180725C  008020E5          .fphead n, l, W, BU, br, nosat, 0101001b
  11807260  68C10802                  MVKH    .S1    11820000h, A4  ; XREF OUT: 0x1182DEF8:off_1182DEF8
  11807264  3C64                      LDW     .D1    *A4[A3], A3
  11807266  6E6C                      NOP            4
  11807268  62B38C00                  BNOP    .S2X   A3, 5  ; XREF OUT: 0x1180726C:loc_1180726C, 0x11807280:loc_11807280, 0x11807290:loc_11807290, 0x118072A0:loc_118072A0
loc_1180726C:
  ; XREF IN: 0x11807256(Code_Near_Jump), 0x11807268(Code_Near_Jump), 0x1182DF10(Data_Offset), 0x1182DF14(Data_Offset), 0x1182DF18(Data_Offset), 0x1182DF1C(Data_Offset), 0x1182DF30(Data_Offset), 0x1182DF34(Data_Offset)
  1180726C  2A4A1002                  MVK     .S2    2094h, B4
  11807270  6AC00802                  MVKH    .S2    11800000h, B4  ; XREF OUT: 0x11802094:sub_11802094
  11807274  7E6A0002                  STW     .D2    B4, *B14(1A8h)  ; XREF OUT: 0x1182D6B0:off_1182D6B0
  11807278  20A16600                  BNOP    .S1    loc_1180732C, 5  ; XREF OUT: 0x1180732C:loc_1180732C
  1180727C  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
loc_11807280:
  ; XREF IN: 0x11807268(Code_Near_Jump), 0x1182DF38(Data_Offset)
  11807280  2A760B02                  MVK     .S2    16ECh, B4
  11807284  6AC00802                  MVKH    .S2    11800000h, B4  ; XREF OUT: 0x118016EC:sub_118016EC
  11807288  7E6A0002                  STW     .D2    B4, *B14(1A8h)  ; XREF OUT: 0x1182D6B0:off_1182D6B0
  1180728C  20A12B00                  BNOP    .S1    loc_1180732C, 5  ; XREF OUT: 0x1180732C:loc_1180732C
loc_11807290:
  ; XREF IN: 0x11807268(Code_Near_Jump), 0x1182DF2C(Data_Offset)
  11807290  2A760B02                  MVK     .S2    16ECh, B4
  11807294  6AC00802                  MVKH    .S2    11800000h, B4  ; XREF OUT: 0x118016EC:sub_118016EC
  11807298  7E6A0002                  STW     .D2    B4, *B14(1A8h)  ; XREF OUT: 0x1182D6B0:off_1182D6B0
  1180729C  20A12B00                  BNOP    .S1    loc_1180732C, 5  ; XREF OUT: 0x1180732C:loc_1180732C
loc_118072A0:
  ; XREF IN: 0x11807268(Code_Near_Jump), 0x1182DF28(Data_Offset)
  118072A0  2A760B02                  MVK     .S2    16ECh, B4
  118072A4  6AC00802                  MVKH    .S2    11800000h, B4  ; XREF OUT: 0x118016EC:sub_118016EC
  118072A8  7E6A0002                  STW     .D2    B4, *B14(1A8h)  ; XREF OUT: 0x1182D6B0:off_1182D6B0
  118072AC  20A12300                  BNOP    .S1    loc_1180732C, 5  ; XREF OUT: 0x1180732C:loc_1180732C
loc_118072B0:
  ; XREF IN: 0x11807268(Code_Near_Jump), 0x1182DF24(Data_Offset)
  118072B0  2A760B02                  MVK     .S2    16ECh, B4
  118072B4  6AC00802                  MVKH    .S2    11800000h, B4  ; XREF OUT: 0x118016EC:sub_118016EC
  118072B8  7E6A0002                  STW     .D2    B4, *B14(1A8h)  ; XREF OUT: 0x1182D6B0:off_1182D6B0
  118072BC  20A12300                  BNOP    .S1    loc_1180732C, 5  ; XREF OUT: 0x1180732C:loc_1180732C
loc_118072C0:
  ; XREF IN: 0x11807268(Code_Near_Jump), 0x1182DF20(Data_Offset)
  118072C0  2A4A0A02                  MVK     .S2    1494h, B4
  118072C4  6AC00802                  MVKH    .S2    11800000h, B4  ; XREF OUT: 0x11801494:sub_11801494
  118072C8  7E6A0002                  STW     .D2    B4, *B14(1A8h)  ; XREF OUT: 0x1182D6B0:off_1182D6B0
  118072CC  20A11B00                  BNOP    .S1    loc_1180732C, 5  ; XREF OUT: 0x1180732C:loc_1180732C
loc_118072D0:
  ; XREF IN: 0x11807268(Code_Near_Jump), 0x1182DF0C(Data_Offset)
  118072D0  2AF20802                  MVK     .S2    11E4h, B4
  118072D4  6AC00802                  MVKH    .S2    11800000h, B4  ; XREF OUT: 0x118011E4:sub_118011E4
  118072D8  7E6A0002                  STW     .D2    B4, *B14(1A8h)  ; XREF OUT: 0x1182D6B0:off_1182D6B0
  118072DC  20A11B00                  BNOP    .S1    loc_1180732C, 5  ; XREF OUT: 0x1180732C:loc_1180732C
loc_118072E0:
  ; XREF IN: 0x11807268(Code_Near_Jump), 0x1182DF08(Data_Offset)
  118072E0  2AF20802                  MVK     .S2    11E4h, B4
  118072E4  6AC00802                  MVKH    .S2    11800000h, B4  ; XREF OUT: 0x118011E4:sub_118011E4
  118072E8  7E6A0002                  STW     .D2    B4, *B14(1A8h)  ; XREF OUT: 0x1182D6B0:off_1182D6B0
  118072EC  20A11300                  BNOP    .S1    loc_1180732C, 5  ; XREF OUT: 0x1180732C:loc_1180732C
loc_118072F0:
  ; XREF IN: 0x11807268(Code_Near_Jump), 0x1182DF04(Data_Offset)
  118072F0  2AE40602                  MVK     .S2    0DC8h, B4
  118072F4  6AC00802                  MVKH    .S2    11800000h, B4  ; XREF OUT: 0x11800DC8:sub_11800DC8
  118072F8  7E6A0002                  STW     .D2    B4, *B14(1A8h)  ; XREF OUT: 0x1182D6B0:off_1182D6B0
  118072FC  20A11300                  BNOP    .S1    loc_1180732C, 5  ; XREF OUT: 0x1180732C:loc_1180732C
loc_11807300:
  ; XREF IN: 0x11807268(Code_Near_Jump), 0x1182DF00(Data_Offset)
  11807300  2AE40602                  MVK     .S2    0DC8h, B4
  11807304  6AC00802                  MVKH    .S2    11800000h, B4  ; XREF OUT: 0x11800DC8:sub_11800DC8
  11807308  7E6A0002                  STW     .D2    B4, *B14(1A8h)  ; XREF OUT: 0x1182D6B0:off_1182D6B0
  1180730C  20A10B00                  BNOP    .S1    loc_1180732C, 5  ; XREF OUT: 0x1180732C:loc_1180732C
loc_11807310:
  ; XREF IN: 0x11807268(Code_Near_Jump), 0x1182DEFC(Data_Offset)
  11807310  2A4A1002                  MVK     .S2    2094h, B4
  11807314  6AC00802                  MVKH    .S2    11800000h, B4  ; XREF OUT: 0x11802094:sub_11802094
  11807318  7E6A0002                  STW     .D2    B4, *B14(1A8h)  ; XREF OUT: 0x1182D6B0:off_1182D6B0
  1180731C  20A10B00                  BNOP    .S1    loc_1180732C, 5  ; XREF OUT: 0x1180732C:loc_1180732C
loc_11807320:
  ; XREF IN: 0x11807268(Code_Near_Jump), 0x1182DEF8(Data_Offset)
  11807320  2A4A1002                  MVK     .S2    2094h, B4
  11807324  6AC00802                  MVKH    .S2    11800000h, B4  ; XREF OUT: 0x11802094:sub_11802094
  11807328  7E6A0002                  STW     .D2    B4, *B14(1A8h)  ; XREF OUT: 0x1182D6B0:off_1182D6B0
loc_1180732C:
  ; XREF IN: 0x11807250(Code_Near_Jump), 0x11807278(Code_Near_Jump), 0x1180728C(Code_Near_Jump), 0x1180729C(Code_Near_Jump), 0x118072AC(Code_Near_Jump), 0x118072BC(Code_Near_Jump), 0x118072CC(Code_Near_Jump), 0x118072DC(Code_Near_Jump), ... (+4)
  1180732C  E4923C05                  LDW     .D2    *++B15(10h), A10
  11807330  F771                      LDW     .D2    *++B15(8), B3
  11807332  7775                      LDW     .D2    *++B15(8), B10
  11807334  6E4C                      NOP            3
  11807336  EFA1                      BNOP    .S2    B3, 5
