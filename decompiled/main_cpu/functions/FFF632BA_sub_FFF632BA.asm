; ============================================================================
; Function: sub_FFF632BA
; Address:  0xFFF632BA - 0xFFF63319 (size=95 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF638B6 (sub_FFF6386A) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF613DD (sub_FFF613DD) [Code_Near_Call]
;   -> 0xFFF62817 (sub_FFF62817) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9F0D8: 'C:\\IC-7100\\Voice'
; ============================================================================

sub_FFF632BA:
  ; XREF IN: 0xFFF638B6(Code_Near_Call)
  FFF632BA  6E68              pushm   r6-r8
  FFF632BC  EF36              mov.l   r3, r6
  FFF632BE  EF18              mov.l   r1, r8
  FFF632C0  FB12D0190000      mov.l   #byte_19D0, r1  ; XREF OUT: 0x000019D0:byte_19D0
  FFF632C6  EF27              mov.l   r2, r7
  FFF632C8  05329BFF          bsr.a   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF632CC  FB32D0190000      mov.l   #byte_19D0, r3  ; XREF OUT: 0x000019D0:byte_19D0
  FFF632D2  FB12D8F0F9FF      mov.l   #aCIc7100Voice_2, r1; "C:\\IC-7100\\Voice"  ; XREF OUT: 0xFFF9F0D8:aCIc7100Voice_2
  FFF632D8  EF62              mov.l   r6, r2
  FFF632DA  0503E1FF          bsr.a   sub_FFF613DD  ; XREF OUT: 0xFFF613DD:sub_FFF613DD
  FFF632DE  E371              mov.l   r1, [r7]
  FFF632E0  754244            mov.l   #44h, r2 ; 'D'
  FFF632E3  3934F5            bsr.w   sub_FFF62817  ; XREF OUT: 0xFFF62817:sub_FFF62817
  FFF632E6  7501FB            cmp     #-5, r1
  FFF632E9  2121              bne.b   loc_FFF6330A  ; XREF OUT: 0xFFF6330A:loc_FFF6330A
  FFF632EB  5B85              movu.b  r8, r5
  FFF632ED  FB421C78F8FF      mov.l   #unk_FFF8781C, r4  ; XREF OUT: 0xFFF8781C:unk_FFF8781C
  FFF632F3  751544            mul     #44h, r5 ; 'D'
  FFF632F6  4B54              add     r5, r4
  FFF632F8  A94D              mov.l   14h[r4], r5
  FFF632FA  F85600            mov.l   #0, [r5]
  FFF632FD  A945              mov.l   10h[r4], r5
  FFF632FF  F85600            mov.l   #0, [r5]
  FFF63302  A8C5              mov.l   8[r4], r5
  FFF63304  F856FF            mov.l   #-1, [r5]
  FFF63307  3F6803            rtsd    #0Ch, r6-r8
loc_FFF6330A:
  ; XREF IN: 0xFFF632E9(Code_Near_Jump)
  FFF6330A  6101              cmp     #0, r1
  FFF6330C  12                beq.s   loc_FFF63316  ; XREF OUT: 0xFFF63316:loc_FFF63316
  FFF6330D  FB42271A0100      mov.l   #byte_11A27, r4  ; XREF OUT: 0x00011A27:byte_11A27
  FFF63313  F84401            mov.b   #1, [r4]
loc_FFF63316:
  ; XREF IN: 0xFFF6330C(Code_Near_Jump)
  FFF63316  3F6803            rtsd    #0Ch, r6-r8
