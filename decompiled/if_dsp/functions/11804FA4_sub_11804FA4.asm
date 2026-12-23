; ============================================================================
; Function: sub_11804FA4
; Address:  0x11804FA4 - 0x11804FCC (size=40 bytes, chunks=1)
; ============================================================================

sub_11804FA4:
  ; XREF IN: 0x11806DC0(Data_Offset), 0x11806E98(Data_Offset), 0x11806EE4(Data_Offset), 0x11806F2C(Data_Offset), 0x11806F74(Data_Offset), 0x11806FBC(Data_Offset), 0x11807004(Data_Offset), 0x1180704C(Data_Offset), ... (+7)
  11804FA4  6EA10002                  LDW     .D2    *B14(284h), B4  ; XREF OUT: 0x1182D78C:dword_1182D78C
  11804FA8  6E6B8002                  LDW     .D2    *B14(1ACh), B5  ; XREF OUT: 0x1182D6B4:off_1182D6B4
  11804FAC  6E4C                      NOP            3
  11804FAE  2712                      CMPLT   .L2    0, B4, B0
  11804FB0  A2E11302          ||      ADD     .S2    -1, B4, B4
  11804FB4  7EA10022            [B0]  STW     .D2    B4, *B14(284h)  ; XREF OUT: 0x1182D78C:dword_1182D78C
  11804FB8  7E9F8032            [!B0] STW     .D2    B5, *B14(27Ch)  ; XREF OUT: 0x1182D784:off_1182D784
  11804FBC  800000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11804FC0  5AA30032            [!B0] MVK     .L2    0, B4
  11804FC4  7EA10032            [!B0] STW     .D2    B4, *B14(284h)  ; XREF OUT: 0x1182D78C:dword_1182D78C
  11804FC8  2606                      MVK     .L1    0, A4
  11804FCA  EFA1                      BNOP    .S2    B3, 5
