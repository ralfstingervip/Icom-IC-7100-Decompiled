; ============================================================================
; Function: sub_FFF2997A
; Address:  0xFFF2997A - 0xFFF29996 (size=28 bytes, chunks=1)
; Callers (11):
;   <- 0xFFF2AE5A (sub_FFF2ADFE) [Code_Near_Call]
;   <- 0xFFF2AE64 (sub_FFF2ADFE) [Code_Near_Call]
;   <- 0xFFF3E9A2 (sub_FFF3E959) [Code_Near_Call]
;   <- 0xFFF3E9AC (sub_FFF3E959) [Code_Near_Call]
;   <- 0xFFF3EA02 (sub_FFF3E9C7) [Code_Near_Call]
;   <- 0xFFF3EA0E (sub_FFF3E9C7) [Code_Near_Jump]
;   <- 0xFFF3EA6B (sub_FFF3EA31) [Code_Near_Call]
;   <- 0xFFF3F814 (sub_FFF3F790) [Code_Near_Call]
;   <- 0xFFF3F81E (sub_FFF3F790) [Code_Near_Call]
;   <- 0xFFF3F877 (sub_FFF3F790) [Code_Near_Call]
;   <- 0xFFF3F881 (sub_FFF3F790) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF29B69 (sub_FFF29B69) [Code_Near_Call]
; ============================================================================

sub_FFF2997A:
  ; XREF IN: 0xFFF2AE5A(Code_Near_Call), 0xFFF2AE64(Code_Near_Call), 0xFFF3E9A2(Code_Near_Call), 0xFFF3E9AC(Code_Near_Call), 0xFFF3EA02(Code_Near_Call), 0xFFF3EA0E(Code_Near_Jump), 0xFFF3EA6B(Code_Near_Call), 0xFFF3F814(Code_Near_Call), ... (+3)
  FFF2997A  7EA6              push.l  r6
  FFF2997C  EF16              mov.l   r1, r6
  FFF2997E  39EB01            bsr.w   sub_FFF29B69  ; XREF OUT: 0xFFF29B69:sub_FFF29B69
  FFF29981  EF15              mov.l   r1, r5
  FFF29983  FB224455F8FF      mov.l   #unk_FFF85544, r2  ; XREF OUT: 0xFFF85544:unk_FFF85544
  FFF29989  63C5              mul     #0Ch, r5
  FFF2998B  4B52              add     r5, r2
  FFF2998D  66C3              mov.l   #0Ch, r3
  FFF2998F  EF61              mov.l   r6, r1
  FFF29991  7F8F              smovf
  FFF29993  3F6601            rtsd    #4, r6-r6
