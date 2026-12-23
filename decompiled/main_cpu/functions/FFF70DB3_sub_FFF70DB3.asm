; ============================================================================
; Function: sub_FFF70DB3
; Address:  0xFFF70DB3 - 0xFFF70DDD (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF70B59 (sub_FFF70B3A) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF70973 (sub_FFF70973) [Code_Near_Call]
;   -> 0xFFF703EC (sub_FFF703EC) [Code_Near_Call]
; ============================================================================

sub_FFF70DB3:
  ; XREF IN: 0xFFF70B59(Code_Near_Call)
  FFF70DB3  FB1AAA01          mov.l   #1AAh, r1
  FFF70DB7  05BCFBFF          bsr.a   sub_FFF70973  ; XREF OUT: 0xFFF70973:sub_FFF70973
  FFF70DBB  EF12              mov.l   r1, r2
  FFF70DBD  6614              mov.l   #1, r4
  FFF70DBF  6653              mov.l   #5, r3
  FFF70DC1  754148            mov.l   #48h, r1 ; 'H'
  FFF70DC4  0528F6FF          bsr.a   sub_FFF703EC  ; XREF OUT: 0xFFF703EC:sub_FFF703EC
  FFF70DC8  6101              cmp     #0, r1
  FFF70DCA  2910              blt.b   loc_FFF70DDA  ; XREF OUT: 0xFFF70DDA:loc_FFF70DDA
  FFF70DCC  FB42AB2B0100      mov.l   #byte_12BAB, r4  ; XREF OUT: 0x00012BAB:byte_12BAB
  FFF70DD2  B145              movu.b  4[r4], r5
  FFF70DD4  6611              mov.l   #1, r1
  FFF70DD6  7555AA            cmp     #-56h, r5
  FFF70DD9  13                beq.s   loc_FFF70DDC  ; XREF OUT: 0xFFF70DDC:loc_FFF70DDC
loc_FFF70DDA:
  ; XREF IN: 0xFFF70DCA(Code_Near_Jump)
  FFF70DDA  6601              mov.l   #0, r1
loc_FFF70DDC:
  ; XREF IN: 0xFFF70DD9(Code_Near_Jump)
  FFF70DDC  02                rts
