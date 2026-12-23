; ============================================================================
; Function: sub_FFF59206
; Address:  0xFFF59206 - 0xFFF59251 (size=75 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5926A (sub_FFF59251) [Code_Near_Jump]
;   <- 0xFFF59273 (sub_FFF5926D) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF1AA89 (sub_FFF1AA89) [Code_Near_Call]
; ============================================================================

sub_FFF59206:
  ; XREF IN: 0xFFF5926A(Code_Near_Jump), 0xFFF59273(Code_Near_Jump)
  FFF59206  6E6A              pushm   r6-r10
  FFF59208  6608              mov.l   #0, r8
  FFF5920A  EF8A              mov.l   r8, r10
  FFF5920C  EF82              mov.l   r8, r2
  FFF5920E  FB9EFFFF00        mov.l   #byte_FFFF, r9  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF59213  6687              mov.l   #8, r7
  FFF59215  EF14              mov.l   r1, r4
loc_FFF59217:
  ; XREF IN: 0xFFF59226(Code_Near_Jump)
  FFF59217  5845              movu.b  [r4], r5
  FFF59219  6105              cmp     #0, r5
  FFF5921B  210D              bne.b   loc_FFF59228  ; XREF OUT: 0xFFF59228:loc_FFF59228
  FFF5921D  6218              add     #1, r8
  FFF5921F  5B88              movu.b  r8, r8
  FFF59221  6214              add     #1, r4
  FFF59223  755870            cmp     #70h, r8 ; 'p'
  FFF59226  2BF1              ble.b   loc_FFF59217  ; XREF OUT: 0xFFF59217:loc_FFF59217
loc_FFF59228:
  ; XREF IN: 0xFFF5921B(Code_Near_Jump)
  FFF59228  755870            cmp     #70h, r8 ; 'p'
  FFF5922B  2304              bltu.b  loc_FFF5922F  ; XREF OUT: 0xFFF5922F:loc_FFF5922F
  FFF5922D  6647              mov.l   #4, r7
loc_FFF5922F:
  ; XREF IN: 0xFFF5922B(Code_Near_Jump)
  FFF5922F  FF2618            add     r1, r8, r6
loc_FFF59232:
  ; XREF IN: 0xFFF5924A(Code_Near_Jump)
  FFF59232  EF61              mov.l   r6, r1
  FFF59234  055518FC          bsr.a   sub_FFF1AA89  ; XREF OUT: 0xFFF1AA89:sub_FFF1AA89
  FFF59238  6101              cmp     #0, r1
  FFF5923A  10                beq.s   loc_FFF59242  ; XREF OUT: 0xFFF59242:loc_FFF59242
  FFF5923B  FDC389            shll    #3, r8, r9
  FFF5923E  4BA9              add     r10, r9
  FFF59240  2E0C              bra.b   loc_FFF5924C  ; XREF OUT: 0xFFF5924C:loc_FFF5924C
loc_FFF59242:
  ; XREF IN: 0xFFF5923A(Code_Near_Jump)
  FFF59242  621A              add     #1, r10
  FFF59244  5BAA              movu.b  r10, r10
  FFF59246  EFA2              mov.l   r10, r2
  FFF59248  477A              cmp     r7, r10
  FFF5924A  29E8              blt.b   loc_FFF59232  ; XREF OUT: 0xFFF59232:loc_FFF59232
loc_FFF5924C:
  ; XREF IN: 0xFFF59240(Code_Near_Jump)
  FFF5924C  5F91              movu.w  r9, r1
  FFF5924E  3F6A05            rtsd    #14h, r6-r10
