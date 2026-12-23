; ============================================================================
; Function: sub_11806DB0
; Address:  0x11806DB0 - 0x11806DCC (size=28 bytes, chunks=1)
; ============================================================================

sub_11806DB0:
  11806DB0  281E8001                  MVK     .S1    3Ch, A3
  11806DB4  7CA18001                  STW     .D2    A3, *B14(284h)  ; XREF OUT: 0x1182D78C:dword_1182D78C
  11806DB8  2AD22702                  MVK     .S2    4FA4h, B4
  11806DBC  008020E0          .fphead n, l, W, BU, br, nosat, 0000001b
  11806DC0  6AC00802                  MVKH    .S2    11800000h, B4  ; XREF OUT: 0x11804FA4:sub_11804FA4
  11806DC4  7E9F0002                  STW     .D2    B4, *B14(27Ch)  ; XREF OUT: 0x1182D784:off_1182D784
  11806DC8  62A38C00                  BNOP    .S2    B3, 5
