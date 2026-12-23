; ============================================================================
; Function: sub_FFF0551D
; Address:  0xFFF0551D - 0xFFF055B9 (size=156 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF055F0 (sub_FFF055B9) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF2AF57 (sub_FFF2AF57) [Code_Near_Call]
;   -> 0xFFF2B1CD (sub_FFF2B1CD) [Code_Near_Call]
;   -> 0xFFF054E1 (sub_FFF054E1) [Code_Near_Call]
; ============================================================================

sub_FFF0551D:
  ; XREF IN: 0xFFF055F0(Code_Near_Call)
  FFF0551D  6E6C              pushm   r6-r12
  FFF0551F  7100A4            add     #-5Ch, sp, sp
  FFF05522  5B1A              movu.b  r1, r10
  FFF05524  5B2B              movu.b  r2, r11
  FFF05526  EFA5              mov.l   r10, r5
  FFF05528  63A5              mul     #0Ah, r5
  FFF0552A  FDC1B4            shll    #1, r11, r4
  FFF0552D  4B45              add     r4, r5
  FFF0552F  6215              add     #1, r5
  FFF05531  FBF20AD40000      mov.l   #byte_D40A, r15  ; XREF OUT: 0x0000D40A:byte_D40A
  FFF05537  5B57              movu.b  r5, r7
  FFF05539  58FC              movu.b  [r15], r12
  FFF0553B  F8F400            mov.b   #0, [r15]
  FFF0553E  EF71              mov.l   r7, r1
  FFF05540  05175A02          bsr.a   sub_FFF2AF57  ; XREF OUT: 0xFFF2AF57:sub_FFF2AF57
  FFF05544  717501            add     #1, r7, r5
  FFF05547  5B59              movu.b  r5, r9
  FFF05549  EF16              mov.l   r1, r6
  FFF0554B  EF91              mov.l   r9, r1
  FFF0554D  050A5A02          bsr.a   sub_FFF2AF57  ; XREF OUT: 0xFFF2AF57:sub_FFF2AF57
  FFF05551  6106              cmp     #0, r6
  FFF05553  215B              bne.b   loc_FFF055AE  ; XREF OUT: 0xFFF055AE:loc_FFF055AE
  FFF05555  6101              cmp     #0, r1
  FFF05557  2157              bne.b   loc_FFF055AE  ; XREF OUT: 0xFFF055AE:loc_FFF055AE
  FFF05559  EF03              mov.l   sp, r3
  FFF0555B  6601              mov.l   #0, r1
  FFF0555D  EF72              mov.l   r7, r2
  FFF0555F  056E5C02          bsr.a   sub_FFF2B1CD  ; XREF OUT: 0xFFF2B1CD:sub_FFF2B1CD
  FFF05563  B185              movu.b  5Ch+var_56[sp], r5
  FFF05565  710401            add     #5Ch+var_5B, sp, r4
  FFF05568  6DD5              shll    #1Dh, r5
  FFF0556A  69E5              shlr    #1Eh, r5
  FFF0556C  5B57              movu.b  r5, r7
  FFF0556E  EC48              mov.l   [r4], r8
  FFF05570  6107              cmp     #0, r7
  FFF05572  203C              beq.b   loc_FFF055AE  ; XREF OUT: 0xFFF055AE:loc_FFF055AE
  FFF05574  EF03              mov.l   sp, r3
  FFF05576  6601              mov.l   #0, r1
  FFF05578  EF92              mov.l   r9, r2
  FFF0557A  05535C02          bsr.a   sub_FFF2B1CD  ; XREF OUT: 0xFFF2B1CD:sub_FFF2B1CD
  FFF0557E  710401            add     #5Ch+var_5B, sp, r4
  FFF05581  EC43              mov.l   [r4], r3
  FFF05583  EFA1              mov.l   r10, r1
  FFF05585  EF82              mov.l   r8, r2
  FFF05587  EF36              mov.l   r3, r6
  FFF05589  3958FF            bsr.w   sub_FFF054E1  ; XREF OUT: 0xFFF054E1:sub_FFF054E1
  FFF0558C  6101              cmp     #0, r1
  FFF0558E  2120              bne.b   loc_FFF055AE  ; XREF OUT: 0xFFF055AE:loc_FFF055AE
  FFF05590  EFA3              mov.l   r10, r3
  FFF05592  EFB5              mov.l   r11, r5
  FFF05594  75131B            mul     #1Bh, r3
  FFF05597  6395              mul     #9, r5
  FFF05599  FB4252890000      mov.l   #byte_8952, r4  ; XREF OUT: 0x00008952:byte_8952
  FFF0559F  4B53              add     r5, r3
  FFF055A1  4B34              add     r3, r4
  FFF055A3  C347              mov.b   r7, [r4]
  FFF055A5  714501            add     #1, r4, r5
  FFF055A8  6254              add     #5, r4
  FFF055AA  E358              mov.l   r8, [r5]
  FFF055AC  E346              mov.l   r6, [r4]
loc_FFF055AE:
  ; XREF IN: 0xFFF05553(Code_Near_Jump), 0xFFF05557(Code_Near_Jump), 0xFFF05572(Code_Near_Jump), 0xFFF0558E(Code_Near_Jump)
  FFF055AE  FBF20AD40000      mov.l   #byte_D40A, r15  ; XREF OUT: 0x0000D40A:byte_D40A
  FFF055B4  C3FC              mov.b   r12, [r15]
  FFF055B6  3F6C1E            rtsd    #78h, r6-r12
