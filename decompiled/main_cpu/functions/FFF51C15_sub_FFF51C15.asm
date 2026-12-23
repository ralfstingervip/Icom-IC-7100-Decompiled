; ============================================================================
; Function: sub_FFF51C15
; Address:  0xFFF51C15 - 0xFFF51C67 (size=82 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3B6D3 (sub_FFF3B6A6) [Code_Near_Call]
;   <- 0xFFF3B8AD (sub_FFF3B899) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4D11F (sub_FFF4D11F) [Code_Near_Call]
;   -> 0xFFF4D283 (sub_FFF4D283) [Code_Near_Call]
; ============================================================================

sub_FFF51C15:
  ; XREF IN: 0xFFF3B6D3(Code_Near_Call), 0xFFF3B8AD(Code_Near_Call)
  FFF51C15  6E67              pushm   r6-r7
  FFF51C17  FBF2C40C0000      mov.l   #byte_CC4, r15  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF51C1D  5DF602            movu.w  4[r15], r6
  FFF51C20  6607              mov.l   #0, r7
  FFF51C22  4B16              add     r1, r6
loc_FFF51C24:
  ; XREF IN: 0xFFF51C59(Code_Near_Jump)
  FFF51C24  59F5EC            movu.b  0ECh[r15], r5
  FFF51C27  6115              cmp     #1, r5
  FFF51C29  2110              bne.b   loc_FFF51C39  ; XREF OUT: 0xFFF51C39:loc_FFF51C39
  FFF51C2B  6602              mov.l   #0, r2
  FFF51C2D  5F61              movu.w  r6, r1
  FFF51C2F  05F0B4FF          bsr.a   sub_FFF4D11F  ; XREF OUT: 0xFFF4D11F:sub_FFF4D11F
  FFF51C33  6101              cmp     #0, r1
  FFF51C35  2113              bne.b   loc_FFF51C48  ; XREF OUT: 0xFFF51C48:loc_FFF51C48
  FFF51C37  2E13              bra.b   loc_FFF51C4A  ; XREF OUT: 0xFFF51C4A:loc_FFF51C4A
loc_FFF51C39:
  ; XREF IN: 0xFFF51C29(Code_Near_Jump)
  FFF51C39  6125              cmp     #2, r5
  FFF51C3B  14                beq.s   loc_FFF51C3F  ; XREF OUT: 0xFFF51C3F:loc_FFF51C3F
  FFF51C3C  6135              cmp     #3, r5
  FFF51C3E  1A                bne.s   loc_FFF51C48  ; XREF OUT: 0xFFF51C48:loc_FFF51C48
loc_FFF51C3F:
  ; XREF IN: 0xFFF51C3B(Code_Near_Jump)
  FFF51C3F  5F61              movu.w  r6, r1
  FFF51C41  0542B6FF          bsr.a   sub_FFF4D283  ; XREF OUT: 0xFFF4D283:sub_FFF4D283
  FFF51C45  6101              cmp     #0, r1
  FFF51C47  13                beq.s   loc_FFF51C4A  ; XREF OUT: 0xFFF51C4A:loc_FFF51C4A
loc_FFF51C48:
  ; XREF IN: 0xFFF51C35(Code_Near_Jump), 0xFFF51C3E(Code_Near_Jump)
  FFF51C48  6217              add     #1, r7
loc_FFF51C4A:
  ; XREF IN: 0xFFF51C37(Code_Near_Jump), 0xFFF51C47(Code_Near_Jump)
  FFF51C4A  5F64              movu.w  r6, r4
  FFF51C4C  FBF2C40C0000      mov.l   #byte_CC4, r15  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF51C52  7146FF            add     #-1, r4, r6
  FFF51C55  06C5F402          cmp     4[r15].uw, r4
  FFF51C59  2ACB              bgt.b   loc_FFF51C24  ; XREF OUT: 0xFFF51C24:loc_FFF51C24
  FFF51C5B  5F77              movu.w  r7, r7
  FFF51C5D  6107              cmp     #0, r7
  FFF51C5F  13                beq.s   loc_FFF51C62  ; XREF OUT: 0xFFF51C62:loc_FFF51C62
  FFF51C60  6017              sub     #1, r7
loc_FFF51C62:
  ; XREF IN: 0xFFF51C5F(Code_Near_Jump)
  FFF51C62  5F71              movu.w  r7, r1
  FFF51C64  3F6702            rtsd    #8, r6-r7
