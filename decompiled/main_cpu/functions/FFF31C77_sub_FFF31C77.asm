; ============================================================================
; Function: sub_FFF31C77
; Address:  0xFFF31C77 - 0xFFF31CBC (size=69 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2F612 (sub_FFF2F4CF) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF2E6B7 (sub_FFF2E6B7) [Code_Near_Call]
;   -> 0xFFF3205F (sub_FFF3205F) [Code_Near_Call]
;   -> 0xFFF32117 (sub_FFF32117) [Code_Near_Call]
;   -> 0xFFF2501F (sub_FFF2501F) [Code_Near_Jump]
; ============================================================================

sub_FFF31C77:
  ; XREF IN: 0xFFF2F612(Code_Near_Call)
  FFF31C77  6E67              pushm   r6-r7
  FFF31C79  FB521E340000      mov.l   #byte_341E, r5  ; XREF OUT: 0x0000341E:byte_341E
  FFF31C7F  5C52              movu.w  [r5], r2
  FFF31C81  FB7217B20000      mov.l   #byte_B217, r7  ; XREF OUT: 0x0000B217:byte_B217
  FFF31C87  FB621C1DF8FF      mov.l   #unk_FFF81D1C, r6  ; XREF OUT: 0xFFF81D1C:unk_FFF81D1C
  FFF31C8D  FDC525            shll    #5, r2, r5
  FFF31C90  EF71              mov.l   r7, r1
  FFF31C92  4B56              add     r5, r6
  FFF31C94  3923CA            bsr.w   sub_FFF2E6B7  ; XREF OUT: 0xFFF2E6B7:sub_FFF2E6B7
  FFF31C97  B765              movu.b  1Ch[r6], r5
  FFF31C99  6135              cmp     #3, r5
  FFF31C9B  17                beq.s   loc_FFF31CA2  ; XREF OUT: 0xFFF31CA2:loc_FFF31CA2
  FFF31C9C  6145              cmp     #4, r5
  FFF31C9E  200C              beq.b   loc_FFF31CAA  ; XREF OUT: 0xFFF31CAA:loc_FFF31CAA
  FFF31CA0  2E11              bra.b   loc_FFF31CB1  ; XREF OUT: 0xFFF31CB1:loc_FFF31CB1
loc_FFF31CA2:
  ; XREF IN: 0xFFF31C9B(Code_Near_Jump)
  FFF31CA2  EF71              mov.l   r7, r1
  FFF31CA4  EF62              mov.l   r6, r2
  FFF31CA6  39B903            bsr.w   sub_FFF3205F  ; XREF OUT: 0xFFF3205F:sub_FFF3205F
  FFF31CA9  08                bra.s   loc_FFF31CB1  ; XREF OUT: 0xFFF31CB1:loc_FFF31CB1
loc_FFF31CAA:
  ; XREF IN: 0xFFF31C9E(Code_Near_Jump)
  FFF31CAA  EF71              mov.l   r7, r1
  FFF31CAC  EF62              mov.l   r6, r2
  FFF31CAE  396904            bsr.w   sub_FFF32117  ; XREF OUT: 0xFFF32117:sub_FFF32117
loc_FFF31CB1:
  ; XREF IN: 0xFFF31CA0(Code_Near_Jump), 0xFFF31CA9(Code_Near_Jump)
  FFF31CB1  717207            add     #7, r7, r2
  FFF31CB4  6601              mov.l   #0, r1
  FFF31CB6  6F67              popm    r6-r7
  FFF31CB8  046733FF          bra.a   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
