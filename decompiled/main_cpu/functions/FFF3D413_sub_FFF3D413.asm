; ============================================================================
; Function: sub_FFF3D413
; Address:  0xFFF3D413 - 0xFFF3D468 (size=85 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3D479 (sub_FFF3D468) [Code_Near_Jump]
;   <- 0xFFF3DB9F (sub_FFF3DB72) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3D3B5 (sub_FFF3D3B5) [Code_Near_Call]
; ============================================================================

sub_FFF3D413:
  ; XREF IN: 0xFFF3D479(Code_Near_Jump), 0xFFF3DB9F(Code_Near_Call)
  FFF3D413  6E6D              pushm   r6-r13
  FFF3D415  6607              mov.l   #0, r7
  FFF3D417  EF76              mov.l   r7, r6
  FFF3D419  EF78              mov.l   r7, r8
  FFF3D41B  EF1A              mov.l   r1, r10
  FFF3D41D  EF4D              mov.l   r4, r13
  FFF3D41F  5B3C              movu.b  r3, r12
  FFF3D421  EF29              mov.l   r2, r9
  FFF3D423  2E28              bra.b   loc_FFF3D44B  ; XREF OUT: 0xFFF3D44B:loc_FFF3D44B
loc_FFF3D425:
  ; XREF IN: 0xFFF3D452(Code_Near_Jump)
  FFF3D425  EF65              mov.l   r6, r5
  FFF3D427  5896              movu.b  [r9], r6
  FFF3D429  75562F            cmp     #2Fh, r6 ; '/'
  FFF3D42C  1C                bne.s   loc_FFF3D430  ; XREF OUT: 0xFFF3D430:loc_FFF3D430
  FFF3D42D  754620            mov.l   #20h, r6 ; ' '
loc_FFF3D430:
  ; XREF IN: 0xFFF3D42C(Code_Near_Jump)
  FFF3D430  6118              cmp     #1, r8
  FFF3D432  290C              blt.b   loc_FFF3D43E  ; XREF OUT: 0xFFF3D43E:loc_FFF3D43E
  FFF3D434  755620            cmp     #20h, r6 ; ' '
  FFF3D437  1F                bne.s   loc_FFF3D43E  ; XREF OUT: 0xFFF3D43E:loc_FFF3D43E
  FFF3D438  5B55              movu.b  r5, r5
  FFF3D43A  755520            cmp     #20h, r5 ; ' '
  FFF3D43D  12                beq.s   loc_FFF3D447  ; XREF OUT: 0xFFF3D447:loc_FFF3D447
loc_FFF3D43E:
  ; XREF IN: 0xFFF3D432(Code_Near_Jump), 0xFFF3D437(Code_Near_Jump)
  FFF3D43E  EF61              mov.l   r6, r1
  FFF3D440  3975FF            bsr.w   sub_FFF3D3B5  ; XREF OUT: 0xFFF3D3B5:sub_FFF3D3B5
  FFF3D443  C3B1              mov.b   r1, [r11]
  FFF3D445  6217              add     #1, r7
loc_FFF3D447:
  ; XREF IN: 0xFFF3D43D(Code_Near_Jump)
  FFF3D447  6218              add     #1, r8
  FFF3D449  6219              add     #1, r9
loc_FFF3D44B:
  ; XREF IN: 0xFFF3D423(Code_Near_Jump)
  FFF3D44B  5B77              movu.b  r7, r7
  FFF3D44D  FF2BA7            add     r10, r7, r11
  FFF3D450  47C8              cmp     r12, r8
  FFF3D452  29D3              blt.b   loc_FFF3D425  ; XREF OUT: 0xFFF3D425:loc_FFF3D425
  FFF3D454  6107              cmp     #0, r7
  FFF3D456  12                beq.s   loc_FFF3D460  ; XREF OUT: 0xFFF3D460:loc_FFF3D460
  FFF3D457  FD3CB5            movu.b  [-r11], r5
  FFF3D45A  7555BE            cmp     #-42h, r5
  FFF3D45D  1B                bne.s   loc_FFF3D460  ; XREF OUT: 0xFFF3D460:loc_FFF3D460
  FFF3D45E  6017              sub     #1, r7
loc_FFF3D460:
  ; XREF IN: 0xFFF3D456(Code_Near_Jump), 0xFFF3D45D(Code_Near_Jump)
  FFF3D460  5B71              movu.b  r7, r1
  FFF3D462  FE01AD            mov.b   r13, [r1, r10]
  FFF3D465  3F6D08            rtsd    #20h, r6-r13
