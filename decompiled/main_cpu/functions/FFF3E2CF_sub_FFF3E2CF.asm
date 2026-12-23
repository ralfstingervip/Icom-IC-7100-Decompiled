; ============================================================================
; Function: sub_FFF3E2CF
; Address:  0xFFF3E2CF - 0xFFF3E356 (size=135 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF1BB6A (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF1BD6B (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF1C7B0 (sub_FFF1C774) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Call]
;   -> 0xFFF3E37B (sub_FFF3E37B) [Code_Near_Call]
; ============================================================================

sub_FFF3E2CF:
  ; XREF IN: 0xFFF1C7B0(Code_Near_Call)
  FFF3E2CF  6E69              pushm   r6-r9
  FFF3E2D1  FB12C4D90000      mov.l   #byte_D9C4, r1  ; XREF OUT: 0x0000D9C4:byte_D9C4
  FFF3E2D7  754324            mov.l   #24h, r3 ; '$'
  FFF3E2DA  6602              mov.l   #0, r2
  FFF3E2DC  7F88              sstr.b
  FFF3E2DE  6607              mov.l   #0, r7
  FFF3E2E0  EF78              mov.l   r7, r8
  FFF3E2E2  73792DB500        add     #0B52Dh, r7, r9
  FFF3E2E7  FB62E4CAF9FF      mov.l   #unk_FFF9CAE4, r6  ; XREF OUT: 0xFFF9CAE4:unk_FFF9CAE4
loc_FFF3E2ED:
  ; XREF IN: 0xFFF3E301(Code_Near_Jump)
  FFF3E2ED  FF2198            add     r9, r8, r1
  FFF3E2F0  754311            mov.l   #11h, r3
  FFF3E2F3  EF62              mov.l   r6, r2
  FFF3E2F5  6217              add     #1, r7
  FFF3E2F7  055692FD          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
  FFF3E2FB  718811            add     #11h, r8, r8
  FFF3E2FE  755712            cmp     #12h, r7
  FFF3E301  23EC              bltu.b  loc_FFF3E2ED  ; XREF OUT: 0xFFF3E2ED:loc_FFF3E2ED
  FFF3E303  6F69              popm    r6-r9
  FFF3E305  2E15              bra.b   loc_FFF3E31A  ; XREF OUT: 0xFFF3E31A:loc_FFF3E31A
loc_FFF3E307:
  ; XREF IN: 0xFFF1BB6A(Code_Near_Call)
  FFF3E307  FB52F8090000      mov.l   #byte_9F8, r5  ; XREF OUT: 0x000009F8:byte_9F8
  FFF3E30D  F15D18            bclr    #5, 18h[r5].b
  FFF3E310  FB521C0A0000      mov.l   #byte_A1C, r5  ; XREF OUT: 0x00000A1C:byte_A1C
  FFF3E316  F15F12            bclr    #7, 12h[r5].b
  FFF3E319  02                rts
loc_FFF3E31A:
  ; XREF IN: 0xFFF1BD6B(Code_Near_Call), 0xFFF3E305(Code_Near_Jump)
  FFF3E31A  FB12F8090000      mov.l   #byte_9F8, r1  ; XREF OUT: 0x000009F8:byte_9F8
  FFF3E320  754324            mov.l   #24h, r3 ; '$'
  FFF3E323  6602              mov.l   #0, r2
  FFF3E325  7F88              sstr.b
  FFF3E327  6602              mov.l   #0, r2
  FFF3E329  FB52F8090000      mov.l   #byte_9F8, r5  ; XREF OUT: 0x000009F8:byte_9F8
  FFF3E32F  A1DA              mov.l   r2, 1Ch[r5]
  FFF3E331  A252              mov.l   r2, 20h[r5]
  FFF3E333  FB52F9D90000      mov.l   #byte_D9F9, r5  ; XREF OUT: 0x0000D9F9:byte_D9F9
  FFF3E339  F854FF            mov.b   #-1, [r5]
  FFF3E33C  FB121C0A0000      mov.l   #byte_A1C, r1  ; XREF OUT: 0x00000A1C:byte_A1C
  FFF3E342  754318            mov.l   #18h, r3
  FFF3E345  7F88              sstr.b
  FFF3E347  6601              mov.l   #0, r1
  FFF3E349  393200            bsr.w   sub_FFF3E37B  ; XREF OUT: 0xFFF3E37B:sub_FFF3E37B
  FFF3E34C  FB52F8090000      mov.l   #byte_9F8, r5  ; XREF OUT: 0x000009F8:byte_9F8
  FFF3E352  F15618            bset    #6, 18h[r5].b
  FFF3E355  02                rts
