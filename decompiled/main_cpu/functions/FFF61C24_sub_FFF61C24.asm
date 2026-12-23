; ============================================================================
; Function: sub_FFF61C24
; Address:  0xFFF61C24 - 0xFFF61C7D (size=89 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF61D07 (sub_FFF61CBE) [Code_Near_Call]
;   <- 0xFFF63CC3 (sub_FFF63BCD) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF6276A (sub_FFF6276A) [Code_Near_Call]
;   -> 0xFFF0068C (sub_FFF0068C) [Code_Near_Call]
;   -> 0xFFF643E3 (sub_FFF643E3) [Code_Near_Call]
;   -> 0xFFF61B27 (sub_FFF61B27) [Code_Near_Call]
;   -> 0xFFF00650 (sub_FFF00650) [Code_Near_Call]
; ============================================================================

sub_FFF61C24:
  ; XREF IN: 0xFFF61D07(Code_Near_Call), 0xFFF63CC3(Code_Near_Call)
  FFF61C24  6E68              pushm   r6-r8
  FFF61C26  6080              sub     #8, sp
  FFF61C28  EF17              mov.l   r1, r7
  FFF61C2A  EF34              mov.l   r3, r4
  FFF61C2C  EF28              mov.l   r2, r8
  FFF61C2E  EF01              mov.l   sp, r1
  FFF61C30  6622              mov.l   #2, r2
  FFF61C32  EF73              mov.l   r7, r3
  FFF61C34  39360B            bsr.w   sub_FFF6276A  ; XREF OUT: 0xFFF6276A:sub_FFF6276A
  FFF61C37  6606              mov.l   #0, r6
  FFF61C39  6101              cmp     #0, r1
  FFF61C3B  203D              beq.b   loc_FFF61C78  ; XREF OUT: 0xFFF61C78:loc_FFF61C78
  FFF61C3D  A80C              mov.l   8+var_4[sp], r4
  FFF61C3F  6244              add     #4, r4
  FFF61C41  7554EE            cmp     #-12h, r4
  FFF61C44  2505              bleu.b  loc_FFF61C49  ; XREF OUT: 0xFFF61C49:loc_FFF61C49
  FFF61C46  3E01EA            mov.l   #-16h, 8+var_4[sp]
loc_FFF61C49:
  ; XREF IN: 0xFFF61C44(Code_Near_Jump)
  FFF61C49  66A1              mov.l   #0Ah, r1
  FFF61C4B  0541EAF9          bsr.a   sub_FFF0068C  ; XREF OUT: 0xFFF0068C:sub_FFF0068C
  FFF61C4F  A80C              mov.l   8+var_4[sp], r4
  FFF61C51  EC03              mov.l   8+var_8[sp], r3
  FFF61C53  6244              add     #4, r4
  FFF61C55  FB221D190100      mov.l   #byte_1191D, r2  ; XREF OUT: 0x0001191D:byte_1191D
  FFF61C5B  EF71              mov.l   r7, r1
  FFF61C5D  398627            bsr.w   sub_FFF643E3  ; XREF OUT: 0xFFF643E3:sub_FFF643E3
  FFF61C60  711600            add     #0, r1, r6
  FFF61C63  210F              bne.b   loc_FFF61C72  ; XREF OUT: 0xFFF61C72:loc_FFF61C72
  FFF61C65  FB221D190100      mov.l   #byte_1191D, r2  ; XREF OUT: 0x0001191D:byte_1191D
  FFF61C6B  EF81              mov.l   r8, r1
  FFF61C6D  39BAFE            bsr.w   sub_FFF61B27  ; XREF OUT: 0xFFF61B27:sub_FFF61B27
  FFF61C70  EF16              mov.l   r1, r6
loc_FFF61C72:
  ; XREF IN: 0xFFF61C63(Code_Near_Jump)
  FFF61C72  66A1              mov.l   #0Ah, r1
  FFF61C74  05DCE9F9          bsr.a   sub_FFF00650  ; XREF OUT: 0xFFF00650:sub_FFF00650
loc_FFF61C78:
  ; XREF IN: 0xFFF61C3B(Code_Near_Jump)
  FFF61C78  5B61              movu.b  r6, r1
  FFF61C7A  3F6805            rtsd    #14h, r6-r8
