; ============================================================================
; Function: sub_FFF53710
; Address:  0xFFF53710 - 0xFFF53762 (size=82 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF53663 (sub_FFF53658) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF53F5F (sub_FFF53F5F) [Code_Near_Call]
;   -> 0xFFF5AF5B (sub_FFF5AF5B) [Code_Near_Call]
;   -> 0xFFF5AF1B (sub_FFF5AF1B) [Code_Near_Call]
;   -> 0xFFF54024 (sub_FFF54024) [Code_Near_Call]
;   -> 0xFFF53FC6 (sub_FFF53FC6) [Code_Near_Call]
;   -> 0xFFF4D2AB (sub_FFF4D2AB) [Code_Near_Call]
;   -> 0xFFF4D2B3 (sub_FFF4D2B3) [Code_Near_Call]
;   -> 0xFFF5AEB1 (sub_FFF5AEB1) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF53710:
  ; XREF IN: 0xFFF53663(Code_Near_Call)
  FFF53710  7EA6              push.l  r6
  FFF53712  394D08            bsr.w   sub_FFF53F5F  ; XREF OUT: 0xFFF53F5F:sub_FFF53F5F
  FFF53715  05467800          bsr.a   sub_FFF5AF5B  ; XREF OUT: 0xFFF5AF5B:sub_FFF5AF5B
  FFF53719  05027800          bsr.a   sub_FFF5AF1B  ; XREF OUT: 0xFFF5AF1B:sub_FFF5AF1B
  FFF5371D  FB627FF10000      mov.l   #byte_F17F, r6  ; XREF OUT: 0x0000F17F:byte_F17F
  FFF53723  5862              movu.b  [r6], r2
  FFF53725  FB12C0F10000      mov.l   #byte_F1C0, r1  ; XREF OUT: 0x0000F1C0:byte_F1C0
  FFF5372B  39F908            bsr.w   sub_FFF54024  ; XREF OUT: 0xFFF54024:sub_FFF54024
  FFF5372E  399808            bsr.w   sub_FFF53FC6  ; XREF OUT: 0xFFF53FC6:sub_FFF53FC6
  FFF53731  5862              movu.b  [r6], r2
  FFF53733  EF21              mov.l   r2, r1
  FFF53735  05769BFF          bsr.a   sub_FFF4D2AB  ; XREF OUT: 0xFFF4D2AB:sub_FFF4D2AB
  FFF53739  5862              movu.b  [r6], r2
  FFF5373B  FB12C6F10000      mov.l   #byte_F1C6, r1  ; XREF OUT: 0x0000F1C6:byte_F1C6
  FFF53741  6623              mov.l   #2, r3
  FFF53743  05709BFF          bsr.a   sub_FFF4D2B3  ; XREF OUT: 0xFFF4D2B3:sub_FFF4D2B3
  FFF53747  5864              movu.b  [r6], r4
  FFF53749  FB5244CF0000      mov.l   #byte_CF44, r5  ; XREF OUT: 0x0000CF44:byte_CF44
  FFF5374F  FEC451            movu.b  [r4, r5], r1
  FFF53752  055F7700          bsr.a   sub_FFF5AEB1  ; XREF OUT: 0xFFF5AEB1:sub_FFF5AEB1
  FFF53756  6101              cmp     #0, r1
  FFF53758  1D                bne.s   loc_FFF5375D  ; XREF OUT: 0xFFF5375D:loc_FFF5375D
  FFF53759  051688FE          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF5375D:
  ; XREF IN: 0xFFF53758(Code_Near_Jump)
  FFF5375D  6621              mov.l   #2, r1
  FFF5375F  3F6601            rtsd    #4, r6-r6
