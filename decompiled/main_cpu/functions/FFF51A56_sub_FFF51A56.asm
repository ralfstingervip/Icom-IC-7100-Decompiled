; ============================================================================
; Function: sub_FFF51A56
; Address:  0xFFF51A56 - 0xFFF51ABD (size=103 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF509BB (sub_FFF509AB) [Code_Near_Jump]
;   <- 0xFFF50F67 (sub_FFF50F43) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5185C (sub_FFF5185C) [Code_Near_Call]
; ============================================================================

sub_FFF51A56:
  ; XREF IN: 0xFFF509BB(Code_Near_Jump), 0xFFF50F67(Code_Near_Call)
  FFF51A56  6E6C              pushm   r6-r12
  FFF51A58  3904FE            bsr.w   sub_FFF5185C  ; XREF OUT: 0xFFF5185C:sub_FFF5185C
  FFF51A5B  664C              mov.l   #4, r12
  FFF51A5D  FB92FC080000      mov.l   #byte_8FC, r9  ; XREF OUT: 0x000008FC:byte_8FC
  FFF51A63  FBA2680D0000      mov.l   #byte_D68, r10  ; XREF OUT: 0x00000D68:byte_D68
  FFF51A69  FB82440D0000      mov.l   #byte_D44, r8  ; XREF OUT: 0x00000D44:byte_D44
  FFF51A6F  FB6264090000      mov.l   #byte_964, r6  ; XREF OUT: 0x00000964:byte_964
  FFF51A75  FB72D40C0000      mov.l   #byte_CD4, r7  ; XREF OUT: 0x00000CD4:byte_CD4
  FFF51A7B  FBB204090000      mov.l   #byte_904, r11  ; XREF OUT: 0x00000904:byte_904
loc_FFF51A81:
  ; XREF IN: 0xFFF51AB8(Code_Near_Jump)
  FFF51A81  D0A9              mov.w   [r10], [r9]
  FFF51A83  EFB1              mov.l   r11, r1
  FFF51A85  EF72              mov.l   r7, r2
  FFF51A87  754310            mov.l   #10h, r3
  FFF51A8A  7F8F              smovf
  FFF51A8C  FB42C40C0000      mov.l   #byte_CC4, r4  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF51A92  5945EC            movu.b  0ECh[r4], r5
  FFF51A95  6125              cmp     #2, r5
  FFF51A97  200E              beq.b   loc_FFF51AA5  ; XREF OUT: 0xFFF51AA5:loc_FFF51AA5
  FFF51A99  6135              cmp     #3, r5
  FFF51A9B  12                beq.s   loc_FFF51AA5  ; XREF OUT: 0xFFF51AA5:loc_FFF51AA5
  FFF51A9C  5885              movu.b  [r8], r5
  FFF51A9E  6105              cmp     #0, r5
  FFF51AA0  1D                bne.s   loc_FFF51AA5  ; XREF OUT: 0xFFF51AA5:loc_FFF51AA5
  FFF51AA1  F86401            mov.b   #1, [r6]
  FFF51AA4  0C                bra.s   loc_FFF51AA8  ; XREF OUT: 0xFFF51AA8:loc_FFF51AA8
loc_FFF51AA5:
  ; XREF IN: 0xFFF51A97(Code_Near_Jump), 0xFFF51A9B(Code_Near_Jump), 0xFFF51AA0(Code_Near_Jump)
  FFF51AA5  F86400            mov.b   #0, [r6]
loc_FFF51AA8:
  ; XREF IN: 0xFFF51AA4(Code_Near_Jump)
  FFF51AA8  6216              add     #1, r6
  FFF51AAA  6218              add     #1, r8
  FFF51AAC  622A              add     #2, r10
  FFF51AAE  6229              add     #2, r9
  FFF51AB0  71BB10            add     #10h, r11, r11
  FFF51AB3  717710            add     #10h, r7, r7
  FFF51AB6  601C              sub     #1, r12
  FFF51AB8  21C9              bne.b   loc_FFF51A81  ; XREF OUT: 0xFFF51A81:loc_FFF51A81
  FFF51ABA  3F6C07            rtsd    #1Ch, r6-r12
