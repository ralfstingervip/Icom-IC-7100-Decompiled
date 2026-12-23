; ============================================================================
; Function: sub_FFF5C73E
; Address:  0xFFF5C73E - 0xFFF5C79E (size=96 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF593AA (sub_FFF5934D) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF57BD6 (sub_FFF57BD6) [Code_Near_Call]
;   -> 0xFFF5C70C (sub_FFF5C70C) [Code_Near_Call]
; ============================================================================

sub_FFF5C73E:
  ; XREF IN: 0xFFF593AA(Code_Near_Call)
  FFF5C73E  6E68              pushm   r6-r8
  FFF5C740  5B35              movu.b  r3, r5
  FFF5C742  EF27              mov.l   r2, r7
  FFF5C744  5F18              movu.w  r1, r8
  FFF5C746  6105              cmp     #0, r5
  FFF5C748  2043              beq.b   loc_FFF5C78B  ; XREF OUT: 0xFFF5C78B:loc_FFF5C78B
  FFF5C74A  B275              movu.b  8[r7], r5
  FFF5C74C  6DC5              shll    #1Ch, r5
  FFF5C74E  69E5              shlr    #1Eh, r5
  FFF5C750  5B54              movu.b  r5, r4
  FFF5C752  6104              cmp     #0, r4
  FFF5C754  2037              beq.b   loc_FFF5C78B  ; XREF OUT: 0xFFF5C78B:loc_FFF5C78B
  FFF5C756  EF86              mov.l   r8, r6
  FFF5C758  6336              mul     #3, r6
  FFF5C75A  FB122CFF0000      mov.l   #byte_FF2C, r1  ; XREF OUT: 0x0000FF2C:byte_FF2C
  FFF5C760  4B61              add     r6, r1
  FFF5C762  717232            add     #32h, r7, r2 ; '2'
  FFF5C765  6633              mov.l   #3, r3
  FFF5C767  7F8F              smovf
  FFF5C769  FB12B8090100      mov.l   #byte_109B8, r1  ; XREF OUT: 0x000109B8:byte_109B8
  FFF5C76F  4B61              add     r6, r1
  FFF5C771  717236            add     #36h, r7, r2 ; '6'
  FFF5C774  6633              mov.l   #3, r3
  FFF5C776  7F8F              smovf
  FFF5C778  EF82              mov.l   r8, r2
  FFF5C77A  597435            movu.b  35h[r7], r4
  FFF5C77D  597339            movu.b  39h[r7], r3
  FFF5C780  FB1244140100      mov.l   #byte_11444, r1  ; XREF OUT: 0x00011444:byte_11444
  FFF5C786  0550B4FF          bsr.a   sub_FFF57BD6  ; XREF OUT: 0xFFF57BD6:sub_FFF57BD6
  FFF5C78A  0E                bra.s   loc_FFF5C790  ; XREF OUT: 0xFFF5C790:loc_FFF5C790
loc_FFF5C78B:
  ; XREF IN: 0xFFF5C748(Code_Near_Jump), 0xFFF5C754(Code_Near_Jump)
  FFF5C78B  EF81              mov.l   r8, r1
  FFF5C78D  397FFF            bsr.w   sub_FFF5C70C  ; XREF OUT: 0xFFF5C70C:sub_FFF5C70C
loc_FFF5C790:
  ; XREF IN: 0xFFF5C78A(Code_Near_Jump)
  FFF5C790  FB422CFF0000      mov.l   #byte_FF2C, r4  ; XREF OUT: 0x0000FF2C:byte_FF2C
  FFF5C796  FA44FA1501        mov.b   #1, 15FAh[r4]
  FFF5C79B  3F6803            rtsd    #0Ch, r6-r8
