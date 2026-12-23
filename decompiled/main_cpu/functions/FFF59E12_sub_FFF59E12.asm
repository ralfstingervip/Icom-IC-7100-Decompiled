; ============================================================================
; Function: sub_FFF59E12
; Address:  0xFFF59E12 - 0xFFF59E33 (size=33 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4D37D (sub_FFF4D37B) [Code_Near_Jump]
;   <- 0xFFF5A279 (sub_FFF5A21E) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF59D8B (sub_FFF59D8B) [Code_Near_Call]
;   -> 0xFFF1AA89 (sub_FFF1AA89) [Code_Near_Call]
; ============================================================================

sub_FFF59E12:
  ; XREF IN: 0xFFF4D37D(Code_Near_Jump), 0xFFF5A279(Code_Near_Call)
  FFF59E12  7EA6              push.l  r6
  FFF59E14  5B11              movu.b  r1, r1
  FFF59E16  3975FF            bsr.w   sub_FFF59D8B  ; XREF OUT: 0xFFF59D8B:sub_FFF59D8B
  FFF59E19  6606              mov.l   #0, r6
  FFF59E1B  EF12              mov.l   r1, r2
  FFF59E1D  7551FF            cmp     #-1, r1
  FFF59E20  200E              beq.b   loc_FFF59E2E  ; XREF OUT: 0xFFF59E2E:loc_FFF59E2E
  FFF59E22  FB122DF70000      mov.l   #byte_F72D, r1  ; XREF OUT: 0x0000F72D:byte_F72D
  FFF59E28  05610CFC          bsr.a   sub_FFF1AA89  ; XREF OUT: 0xFFF1AA89:sub_FFF1AA89
  FFF59E2C  EF16              mov.l   r1, r6
loc_FFF59E2E:
  ; XREF IN: 0xFFF59E20(Code_Near_Jump)
  FFF59E2E  5B61              movu.b  r6, r1
  FFF59E30  3F6601            rtsd    #4, r6-r6
