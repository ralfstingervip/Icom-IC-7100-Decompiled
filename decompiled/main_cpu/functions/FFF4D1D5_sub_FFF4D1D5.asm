; ============================================================================
; Function: sub_FFF4D1D5
; Address:  0xFFF4D1D5 - 0xFFF4D1DB (size=39 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF4C7E7 (sub_FFF4C771) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF50768 (sub_FFF50768) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF4D1D5..0xFFF4D1DB ---
sub_FFF4D1D5:
  ; XREF IN: 0xFFF4C7E7(Code_Near_Call)
  FFF4D1D5  5F11              movu.w  r1, r1
  FFF4D1D7  042FBD00          bra.a   loc_FFF58F06  ; XREF OUT: 0xFFF58F06:loc_FFF58F06
; --- Chunk 0xFFF58F06..0xFFF58F27 ---
loc_FFF58F06:
  ; XREF IN: 0xFFF4D1D7(Code_Near_Jump)
  FFF58F06  7100E8            add     #-18h, sp, sp
  FFF58F09  6605              mov.l   #0, r5
  FFF58F0B  9085              mov.w   r5, 18h+var_14[sp]
  FFF58F0D  8185              mov.b   r5, 18h+var_12[sp]
  FFF58F0F  3C0807            mov.b   #7, 18h+var_10[sp]
  FFF58F12  9181              mov.w   r1, 18h+var_C[sp]
  FFF58F14  A100              mov.l   sp, 18h+var_8[sp]
  FFF58F16  710104            add     #18h+var_14, sp, r1
  FFF58F19  054F78FF          bsr.a   sub_FFF50768  ; XREF OUT: 0xFFF50768:sub_FFF50768
  FFF58F1D  5805              movu.b  18h+var_18[sp], r5
  FFF58F1F  6DC5              shll    #1Ch, r5
  FFF58F21  69E5              shlr    #1Eh, r5
  FFF58F23  5B51              movu.b  r5, r1
  FFF58F25  6706              rtsd    #6
