; ============================================================================
; Function: sub_FFF51C67
; Address:  0xFFF51C67 - 0xFFF51CB3 (size=76 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF509CD (sub_FFF509CB) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4D11F (sub_FFF4D11F) [Code_Near_Call]
;   -> 0xFFF4D283 (sub_FFF4D283) [Code_Near_Call]
; ============================================================================

sub_FFF51C67:
  ; XREF IN: 0xFFF509CD(Code_Near_Call)
  FFF51C67  6E68              pushm   r6-r8
  FFF51C69  FB82C40C0000      mov.l   #byte_CC4, r8  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF51C6F  5D8602            movu.w  4[r8], r6
  FFF51C72  711701            add     #1, r1, r7
loc_FFF51C75:
  ; XREF IN: 0xFFF51CA1(Code_Near_Jump)
  FFF51C75  5985EC            movu.b  0ECh[r8], r5
  FFF51C78  6115              cmp     #1, r5
  FFF51C7A  2110              bne.b   loc_FFF51C8A  ; XREF OUT: 0xFFF51C8A:loc_FFF51C8A
  FFF51C7C  6602              mov.l   #0, r2
  FFF51C7E  5F61              movu.w  r6, r1
  FFF51C80  059FB4FF          bsr.a   sub_FFF4D11F  ; XREF OUT: 0xFFF4D11F:sub_FFF4D11F
  FFF51C84  6101              cmp     #0, r1
  FFF51C86  2113              bne.b   loc_FFF51C99  ; XREF OUT: 0xFFF51C99:loc_FFF51C99
  FFF51C88  2E13              bra.b   loc_FFF51C9B  ; XREF OUT: 0xFFF51C9B:loc_FFF51C9B
loc_FFF51C8A:
  ; XREF IN: 0xFFF51C7A(Code_Near_Jump)
  FFF51C8A  6125              cmp     #2, r5
  FFF51C8C  14                beq.s   loc_FFF51C90  ; XREF OUT: 0xFFF51C90:loc_FFF51C90
  FFF51C8D  6135              cmp     #3, r5
  FFF51C8F  1A                bne.s   loc_FFF51C99  ; XREF OUT: 0xFFF51C99:loc_FFF51C99
loc_FFF51C90:
  ; XREF IN: 0xFFF51C8C(Code_Near_Jump)
  FFF51C90  5F61              movu.w  r6, r1
  FFF51C92  05F1B5FF          bsr.a   sub_FFF4D283  ; XREF OUT: 0xFFF4D283:sub_FFF4D283
  FFF51C96  6101              cmp     #0, r1
  FFF51C98  13                beq.s   loc_FFF51C9B  ; XREF OUT: 0xFFF51C9B:loc_FFF51C9B
loc_FFF51C99:
  ; XREF IN: 0xFFF51C86(Code_Near_Jump), 0xFFF51C8F(Code_Near_Jump)
  FFF51C99  6017              sub     #1, r7
loc_FFF51C9B:
  ; XREF IN: 0xFFF51C88(Code_Near_Jump), 0xFFF51C98(Code_Near_Jump)
  FFF51C9B  5F77              movu.w  r7, r7
  FFF51C9D  6216              add     #1, r6
  FFF51C9F  6107              cmp     #0, r7
  FFF51CA1  21D4              bne.b   loc_FFF51C75  ; XREF OUT: 0xFFF51C75:loc_FFF51C75
  FFF51CA3  06C18602          sub     4[r8].uw, r6
  FFF51CA7  5F66              movu.w  r6, r6
  FFF51CA9  6106              cmp     #0, r6
  FFF51CAB  13                beq.s   loc_FFF51CAE  ; XREF OUT: 0xFFF51CAE:loc_FFF51CAE
  FFF51CAC  6016              sub     #1, r6
loc_FFF51CAE:
  ; XREF IN: 0xFFF51CAB(Code_Near_Jump)
  FFF51CAE  5F61              movu.w  r6, r1
  FFF51CB0  3F6803            rtsd    #0Ch, r6-r8
