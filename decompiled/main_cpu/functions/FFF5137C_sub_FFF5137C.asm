; ============================================================================
; Function: sub_FFF5137C
; Address:  0xFFF5137C - 0xFFF513B9 (size=61 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28E4E (sub_FFF28C7C) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF4F96C (sub_FFF4F96C) [Code_Near_Call]
;   -> 0xFFF50C65 (sub_FFF50C65) [Code_Near_Call]
;   -> 0xFFF50B24 (sub_FFF50B24) [Code_Near_Call]
; ============================================================================

sub_FFF5137C:
  ; XREF IN: 0xFFF28E4E(Code_Near_Call)
  FFF5137C  7EA6              push.l  r6
  FFF5137E  6040              sub     #4, sp
  FFF51380  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF51386  B94D              movu.w  0Ah[r4], r5
  FFF51388  7555A9            cmp     #-57h, r5
  FFF5138B  212B              bne.b   loc_FFF513B6  ; XREF OUT: 0xFFF513B6:loc_FFF513B6
  FFF5138D  FB62ECEA0000      mov.l   #byte_EAEC, r6  ; XREF OUT: 0x0000EAEC:byte_EAEC
  FFF51393  5865              movu.b  [r6], r5
  FFF51395  6105              cmp     #0, r5
  FFF51397  201F              beq.b   loc_FFF513B6  ; XREF OUT: 0xFFF513B6:loc_FFF513B6
  FFF51399  05D3E5FF          bsr.a   sub_FFF4F96C  ; XREF OUT: 0xFFF4F96C:sub_FFF4F96C
  FFF5139D  E301              mov.l   r1, 4+var_4[sp]
  FFF5139F  5805              movu.b  4+var_4[sp], r5
  FFF513A1  6105              cmp     #0, r5
  FFF513A3  2013              beq.b   loc_FFF513B6  ; XREF OUT: 0xFFF513B6:loc_FFF513B6
  FFF513A5  5865              movu.b  [r6], r5
  FFF513A7  EF01              mov.l   sp, r1
  FFF513A9  6115              cmp     #1, r5
  FFF513AB  1D                bne.s   loc_FFF513B0  ; XREF OUT: 0xFFF513B0:loc_FFF513B0
  FFF513AC  39B9F8            bsr.w   sub_FFF50C65  ; XREF OUT: 0xFFF50C65:sub_FFF50C65
  FFF513AF  0C                bra.s   loc_FFF513B3  ; XREF OUT: 0xFFF513B3:loc_FFF513B3
loc_FFF513B0:
  ; XREF IN: 0xFFF513AB(Code_Near_Jump)
  FFF513B0  3974F7            bsr.w   sub_FFF50B24  ; XREF OUT: 0xFFF50B24:sub_FFF50B24
loc_FFF513B3:
  ; XREF IN: 0xFFF513AF(Code_Near_Jump)
  FFF513B3  F86400            mov.b   #0, [r6]
loc_FFF513B6:
  ; XREF IN: 0xFFF5138B(Code_Near_Jump), 0xFFF51397(Code_Near_Jump), 0xFFF513A3(Code_Near_Jump)
  FFF513B6  3F6602            rtsd    #8, r6-r6
