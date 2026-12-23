; ============================================================================
; Function: sub_FFF56BA0
; Address:  0xFFF56BA0 - 0xFFF56BCE (size=46 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF56710 (sub_FFF56705) [Code_Near_Jump]
;   <- 0xFFF56C0A (sub_FFF56BF2) [Code_Near_Call]
;   <- 0xFFF56C81 (sub_FFF56BF2) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF56DBE (sub_FFF56DBE) [Code_Near_Call]
;   -> 0xFFF56EFB (sub_FFF56EFB) [Code_Near_Call]
;   -> 0xFFF56ED0 (sub_FFF56ED0) [Code_Near_Call]
; ============================================================================

sub_FFF56BA0:
  ; XREF IN: 0xFFF56710(Code_Near_Jump), 0xFFF56C0A(Code_Near_Call), 0xFFF56C81(Code_Near_Call)
  FFF56BA0  6E68              pushm   r6-r8
  FFF56BA2  5B26              movu.b  r2, r6
  FFF56BA4  EF18              mov.l   r1, r8
  FFF56BA6  EF61              mov.l   r6, r1
  FFF56BA8  391602            bsr.w   sub_FFF56DBE  ; XREF OUT: 0xFFF56DBE:sub_FFF56DBE
  FFF56BAB  EF15              mov.l   r1, r5
  FFF56BAD  6607              mov.l   #0, r7
  FFF56BAF  6116              cmp     #1, r6
  FFF56BB1  15                beq.s   loc_FFF56BB6  ; XREF OUT: 0xFFF56BB6:loc_FFF56BB6
  FFF56BB2  6136              cmp     #3, r6
  FFF56BB4  210C              bne.b   loc_FFF56BC0  ; XREF OUT: 0xFFF56BC0:loc_FFF56BC0
loc_FFF56BB6:
  ; XREF IN: 0xFFF56BB1(Code_Near_Jump)
  FFF56BB6  EF81              mov.l   r8, r1
  FFF56BB8  EF52              mov.l   r5, r2
  FFF56BBA  394103            bsr.w   sub_FFF56EFB  ; XREF OUT: 0xFFF56EFB:sub_FFF56EFB
  FFF56BBD  6617              mov.l   #1, r7
  FFF56BBF  0A                bra.s   loc_FFF56BC9  ; XREF OUT: 0xFFF56BC9:loc_FFF56BC9
loc_FFF56BC0:
  ; XREF IN: 0xFFF56BB4(Code_Near_Jump)
  FFF56BC0  6025              sub     #2, r5
  FFF56BC2  EF81              mov.l   r8, r1
  FFF56BC4  5B52              movu.b  r5, r2
  FFF56BC6  390A03            bsr.w   sub_FFF56ED0  ; XREF OUT: 0xFFF56ED0:sub_FFF56ED0
loc_FFF56BC9:
  ; XREF IN: 0xFFF56BBF(Code_Near_Jump)
  FFF56BC9  EF71              mov.l   r7, r1
  FFF56BCB  3F6803            rtsd    #0Ch, r6-r8
