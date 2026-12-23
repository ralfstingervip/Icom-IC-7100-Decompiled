; ============================================================================
; Function: sub_FFF31B1B
; Address:  0xFFF31B1B - 0xFFF31B98 (size=125 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2F600 (sub_FFF2F4CF) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF2E6B7 (sub_FFF2E6B7) [Code_Near_Call]
;   -> 0xFFF31E34 (sub_FFF31E34) [Code_Near_Call]
;   -> 0xFFF31E7F (sub_FFF31E7F) [Code_Near_Call]
;   -> 0xFFF31EE6 (sub_FFF31EE6) [Code_Near_Call]
;   -> 0xFFF31F25 (sub_FFF31F25) [Code_Near_Call]
;   -> 0xFFF31FD3 (sub_FFF31FD3) [Code_Near_Call]
;   -> 0xFFF2501F (sub_FFF2501F) [Code_Near_Jump]
; ============================================================================

sub_FFF31B1B:
  ; XREF IN: 0xFFF2F600(Code_Near_Call)
  FFF31B1B  6E67              pushm   r6-r7
  FFF31B1D  FB521E340000      mov.l   #byte_341E, r5  ; XREF OUT: 0x0000341E:byte_341E
  FFF31B23  5C52              movu.w  [r5], r2
  FFF31B25  FB7217B20000      mov.l   #byte_B217, r7  ; XREF OUT: 0x0000B217:byte_B217
  FFF31B2B  FB621C1DF8FF      mov.l   #unk_FFF81D1C, r6  ; XREF OUT: 0xFFF81D1C:unk_FFF81D1C
  FFF31B31  FDC525            shll    #5, r2, r5
  FFF31B34  EF71              mov.l   r7, r1
  FFF31B36  4B56              add     r5, r6
  FFF31B38  397FCB            bsr.w   sub_FFF2E6B7  ; XREF OUT: 0xFFF2E6B7:sub_FFF2E6B7
  FFF31B3B  B765              movu.b  1Ch[r6], r5
  FFF31B3D  6155              cmp     #5, r5
  FFF31B3F  2014              beq.b   loc_FFF31B53  ; XREF OUT: 0xFFF31B53:loc_FFF31B53
  FFF31B41  6165              cmp     #6, r5
  FFF31B43  201C              beq.b   loc_FFF31B5F  ; XREF OUT: 0xFFF31B5F:loc_FFF31B5F
  FFF31B45  6175              cmp     #7, r5
  FFF31B47  2024              beq.b   loc_FFF31B6B  ; XREF OUT: 0xFFF31B6B:loc_FFF31B6B
  FFF31B49  6185              cmp     #8, r5
  FFF31B4B  202C              beq.b   loc_FFF31B77  ; XREF OUT: 0xFFF31B77:loc_FFF31B77
  FFF31B4D  6195              cmp     #9, r5
  FFF31B4F  2034              beq.b   loc_FFF31B83  ; XREF OUT: 0xFFF31B83:loc_FFF31B83
  FFF31B51  2E3C              bra.b   loc_FFF31B8D  ; XREF OUT: 0xFFF31B8D:loc_FFF31B8D
loc_FFF31B53:
  ; XREF IN: 0xFFF31B3F(Code_Near_Jump)
  FFF31B53  717102            add     #2, r7, r1
  FFF31B56  6672              mov.l   #7, r2
  FFF31B58  EF63              mov.l   r6, r3
  FFF31B5A  39DA02            bsr.w   sub_FFF31E34  ; XREF OUT: 0xFFF31E34:sub_FFF31E34
  FFF31B5D  2E30              bra.b   loc_FFF31B8D  ; XREF OUT: 0xFFF31B8D:loc_FFF31B8D
loc_FFF31B5F:
  ; XREF IN: 0xFFF31B43(Code_Near_Jump)
  FFF31B5F  717102            add     #2, r7, r1
  FFF31B62  6672              mov.l   #7, r2
  FFF31B64  EF63              mov.l   r6, r3
  FFF31B66  391903            bsr.w   sub_FFF31E7F  ; XREF OUT: 0xFFF31E7F:sub_FFF31E7F
  FFF31B69  2E24              bra.b   loc_FFF31B8D  ; XREF OUT: 0xFFF31B8D:loc_FFF31B8D
loc_FFF31B6B:
  ; XREF IN: 0xFFF31B47(Code_Near_Jump)
  FFF31B6B  717102            add     #2, r7, r1
  FFF31B6E  6672              mov.l   #7, r2
  FFF31B70  EF63              mov.l   r6, r3
  FFF31B72  397403            bsr.w   sub_FFF31EE6  ; XREF OUT: 0xFFF31EE6:sub_FFF31EE6
  FFF31B75  2E18              bra.b   loc_FFF31B8D  ; XREF OUT: 0xFFF31B8D:loc_FFF31B8D
loc_FFF31B77:
  ; XREF IN: 0xFFF31B4B(Code_Near_Jump)
  FFF31B77  717102            add     #2, r7, r1
  FFF31B7A  6672              mov.l   #7, r2
  FFF31B7C  EF63              mov.l   r6, r3
  FFF31B7E  39A703            bsr.w   sub_FFF31F25  ; XREF OUT: 0xFFF31F25:sub_FFF31F25
  FFF31B81  2E0C              bra.b   loc_FFF31B8D  ; XREF OUT: 0xFFF31B8D:loc_FFF31B8D
loc_FFF31B83:
  ; XREF IN: 0xFFF31B4F(Code_Near_Jump)
  FFF31B83  717102            add     #2, r7, r1
  FFF31B86  6672              mov.l   #7, r2
  FFF31B88  EF63              mov.l   r6, r3
  FFF31B8A  394904            bsr.w   sub_FFF31FD3  ; XREF OUT: 0xFFF31FD3:sub_FFF31FD3
loc_FFF31B8D:
  ; XREF IN: 0xFFF31B51(Code_Near_Jump), 0xFFF31B5D(Code_Near_Jump), 0xFFF31B69(Code_Near_Jump), 0xFFF31B75(Code_Near_Jump), 0xFFF31B81(Code_Near_Jump)
  FFF31B8D  717209            add     #9, r7, r2
  FFF31B90  6601              mov.l   #0, r1
  FFF31B92  6F67              popm    r6-r7
  FFF31B94  048B34FF          bra.a   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
