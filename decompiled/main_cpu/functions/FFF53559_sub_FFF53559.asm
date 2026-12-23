; ============================================================================
; Function: sub_FFF53559
; Address:  0xFFF53559 - 0xFFF5358B (size=50 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28E33 (sub_FFF28C7C) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF57C7C (sub_FFF57C7C) [Code_Near_Call]
;   -> 0xFFF4D381 (sub_FFF4D381) [Code_Near_Call]
;   -> 0xFFF5842A (sub_FFF5842A) [Code_Near_Call]
;   -> 0xFFF445EC (sub_FFF445EC) [Code_Near_Call]
; ============================================================================

sub_FFF53559:
  ; XREF IN: 0xFFF28E33(Code_Near_Call)
  FFF53559  FB42EBEB0000      mov.l   #byte_EBEB, r4  ; XREF OUT: 0x0000EBEB:byte_EBEB
  FFF5355F  5845              movu.b  [r4], r5
  FFF53561  6105              cmp     #0, r5
  FFF53563  2027              beq.b   loc_FFF5358A  ; XREF OUT: 0xFFF5358A:loc_FFF5358A
  FFF53565  6631              mov.l   #3, r1
  FFF53567  05154700          bsr.a   sub_FFF57C7C  ; XREF OUT: 0xFFF57C7C:sub_FFF57C7C
  FFF5356B  6101              cmp     #0, r1
  FFF5356D  211D              bne.b   loc_FFF5358A  ; XREF OUT: 0xFFF5358A:loc_FFF5358A
  FFF5356F  05129EFF          bsr.a   sub_FFF4D381  ; XREF OUT: 0xFFF4D381:sub_FFF4D381
  FFF53573  6101              cmp     #0, r1
  FFF53575  2115              bne.b   loc_FFF5358A  ; XREF OUT: 0xFFF5358A:loc_FFF5358A
  FFF53577  05B34E00          bsr.a   sub_FFF5842A  ; XREF OUT: 0xFFF5842A:sub_FFF5842A
  FFF5357B  6601              mov.l   #0, r1
  FFF5357D  056F10FF          bsr.a   sub_FFF445EC  ; XREF OUT: 0xFFF445EC:sub_FFF445EC
  FFF53581  FB42EBEB0000      mov.l   #byte_EBEB, r4  ; XREF OUT: 0x0000EBEB:byte_EBEB
  FFF53587  F84400            mov.b   #0, [r4]
loc_FFF5358A:
  ; XREF IN: 0xFFF53563(Code_Near_Jump), 0xFFF5356D(Code_Near_Jump), 0xFFF53575(Code_Near_Jump)
  FFF5358A  02                rts
