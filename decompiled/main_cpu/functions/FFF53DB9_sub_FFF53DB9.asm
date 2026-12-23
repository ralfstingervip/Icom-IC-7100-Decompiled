; ============================================================================
; Function: sub_FFF53DB9
; Address:  0xFFF53DB9 - 0xFFF53DF6 (size=61 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28E4A (sub_FFF28C7C) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF4F975 (sub_FFF4F975) [Code_Near_Call]
;   -> 0xFFF537AD (sub_FFF537AD) [Code_Near_Call]
;   -> 0xFFF536AF (sub_FFF536AF) [Code_Near_Call]
; ============================================================================

sub_FFF53DB9:
  ; XREF IN: 0xFFF28E4A(Code_Near_Call)
  FFF53DB9  7EA6              push.l  r6
  FFF53DBB  6040              sub     #4, sp
  FFF53DBD  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF53DC3  B94D              movu.w  0Ah[r4], r5
  FFF53DC5  7555A8            cmp     #-58h, r5
  FFF53DC8  212B              bne.b   loc_FFF53DF3  ; XREF OUT: 0xFFF53DF3:loc_FFF53DF3
  FFF53DCA  FB62E5F10000      mov.l   #byte_F1E5, r6  ; XREF OUT: 0x0000F1E5:byte_F1E5
  FFF53DD0  5865              movu.b  [r6], r5
  FFF53DD2  6105              cmp     #0, r5
  FFF53DD4  201F              beq.b   loc_FFF53DF3  ; XREF OUT: 0xFFF53DF3:loc_FFF53DF3
  FFF53DD6  059FBBFF          bsr.a   sub_FFF4F975  ; XREF OUT: 0xFFF4F975:sub_FFF4F975
  FFF53DDA  E301              mov.l   r1, 4+var_4[sp]
  FFF53DDC  5805              movu.b  4+var_4[sp], r5
  FFF53DDE  6105              cmp     #0, r5
  FFF53DE0  2013              beq.b   loc_FFF53DF3  ; XREF OUT: 0xFFF53DF3:loc_FFF53DF3
  FFF53DE2  5865              movu.b  [r6], r5
  FFF53DE4  EF01              mov.l   sp, r1
  FFF53DE6  6115              cmp     #1, r5
  FFF53DE8  1D                bne.s   loc_FFF53DED  ; XREF OUT: 0xFFF53DED:loc_FFF53DED
  FFF53DE9  39C4F9            bsr.w   sub_FFF537AD  ; XREF OUT: 0xFFF537AD:sub_FFF537AD
  FFF53DEC  0C                bra.s   loc_FFF53DF0  ; XREF OUT: 0xFFF53DF0:loc_FFF53DF0
loc_FFF53DED:
  ; XREF IN: 0xFFF53DE8(Code_Near_Jump)
  FFF53DED  39C2F8            bsr.w   sub_FFF536AF  ; XREF OUT: 0xFFF536AF:sub_FFF536AF
loc_FFF53DF0:
  ; XREF IN: 0xFFF53DEC(Code_Near_Jump)
  FFF53DF0  F86400            mov.b   #0, [r6]
loc_FFF53DF3:
  ; XREF IN: 0xFFF53DC8(Code_Near_Jump), 0xFFF53DD4(Code_Near_Jump), 0xFFF53DE0(Code_Near_Jump)
  FFF53DF3  3F6602            rtsd    #8, r6-r6
