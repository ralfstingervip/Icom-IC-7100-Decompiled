; ============================================================================
; Function: sub_FFF1A96B
; Address:  0xFFF1A96B - 0xFFF1A995 (size=42 bytes, chunks=1)
; Callers (14):
;   <- 0xFFF073A0 (sub_FFF0738E) [Code_Near_Call]
;   <- 0xFFF073C6 (sub_FFF073B4) [Code_Near_Call]
;   <- 0xFFF07401 (sub_FFF073EA) [Code_Near_Call]
;   <- 0xFFF0746A (sub_FFF0744C) [Code_Near_Call]
;   <- 0xFFF08319 (sub_FFF08304) [Code_Near_Call]
;   <- 0xFFF08C9E (sub_FFF08C88) [Code_Near_Call]
;   <- 0xFFF09619 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF0982C (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF0A576 (sub_FFF0A529) [Code_Near_Call]
;   <- 0xFFF1A999 (sub_FFF1A995) [Code_Near_Call]
;   <- 0xFFF1A9A5 (sub_FFF1A995) [Code_Near_Call]
;   <- 0xFFF22898 (sub_FFF2283B) [Code_Near_Call]
;   <- 0xFFF2291C (sub_FFF228EB) [Code_Near_Call]
;   <- 0xFFF2D525 (sub_FFF2D4F9) [Code_Near_Call]
; ============================================================================

sub_FFF1A96B:
  ; XREF IN: 0xFFF073A0(Code_Near_Call), 0xFFF073C6(Code_Near_Call), 0xFFF07401(Code_Near_Call), 0xFFF0746A(Code_Near_Call), 0xFFF08319(Code_Near_Call), 0xFFF08C9E(Code_Near_Call), 0xFFF09619(Code_Near_Call), 0xFFF0982C(Code_Near_Call), ... (+6)
  FFF1A96B  5814              movu.b  [r1], r4
  FFF1A96D  6C84              shll    #8, r4
  FFF1A96F  491401            add     1[r1], r4
  FFF1A972  EF45              mov.l   r4, r5
  FFF1A974  7725F0F000        and     #0F0F0h, r5
  FFF1A979  6815              shlr    #1, r5
  FFF1A97B  76240F0F          and     #0F0Fh, r4
  FFF1A97F  FF2345            add     r4, r5, r3
  FFF1A982  6825              shlr    #2, r5
  FFF1A984  4B53              add     r5, r3
  FFF1A986  FDA835            shar    #8, r3, r5
  FFF1A989  5B51              movu.b  r5, r1
  FFF1A98B  751164            mul     #64h, r1 ; 'd'
  FFF1A98E  5B35              movu.b  r3, r5
  FFF1A990  4B51              add     r5, r1
  FFF1A992  5F11              movu.w  r1, r1
  FFF1A994  02                rts
