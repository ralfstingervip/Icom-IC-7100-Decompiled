; ============================================================================
; Function: sub_FFF3A970
; Address:  0xFFF3A970 - 0xFFF3A9BD (size=77 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF37B72 (sub_FFF37B72) [Code_Near_Call]
; ============================================================================

sub_FFF3A970:
  ; XREF IN: 0xFFF37B72(Code_Near_Call)
  FFF3A970  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3A976  6601              mov.l   #0, r1
  FFF3A978  F5564A            btst    #6, 4Ah[r5].b
  FFF3A97B  211D              bne.b   loc_FFF3A998  ; XREF OUT: 0xFFF3A998:loc_FFF3A998
  FFF3A97D  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3A983  595331            movu.b  31h[r5], r3
  FFF3A986  FB4242CAF9FF      mov.l   #unk_FFF9CA42, r4  ; XREF OUT: 0xFFF9CA42:unk_FFF9CA42
  FFF3A98C  6DD3              shll    #1Dh, r3
  FFF3A98E  69E3              shlr    #1Eh, r3
  FFF3A990  5B35              movu.b  r3, r5
  FFF3A992  6C15              shll    #1, r5
  FFF3A994  FEC541            movu.b  [r5, r4], r1
  FFF3A997  02                rts
loc_FFF3A998:
  ; XREF IN: 0xFFF3A97B(Code_Near_Jump)
  FFF3A998  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3A99E  595235            movu.b  35h[r5], r2
  FFF3A9A1  6603              mov.l   #0, r3
loc_FFF3A9A3:
  ; XREF IN: 0xFFF3A9BA(Code_Near_Jump)
  FFF3A9A3  FB4247CAF9FF      mov.l   #unk_FFF9CA47, r4  ; XREF OUT: 0xFFF9CA47:unk_FFF9CA47
  FFF3A9A9  FDC135            shll    #1, r3, r5
  FFF3A9AC  4B54              add     r5, r4
  FFF3A9AE  4442              cmp     [r4], r2
  FFF3A9B0  1C                bne.s   loc_FFF3A9B4  ; XREF OUT: 0xFFF3A9B4:loc_FFF3A9B4
  FFF3A9B1  B049              movu.b  1[r4], r1
  FFF3A9B3  02                rts
loc_FFF3A9B4:
  ; XREF IN: 0xFFF3A9B0(Code_Near_Jump)
  FFF3A9B4  6213              add     #1, r3
  FFF3A9B6  5B33              movu.b  r3, r3
  FFF3A9B8  6133              cmp     #3, r3
  FFF3A9BA  23E9              bltu.b  loc_FFF3A9A3  ; XREF OUT: 0xFFF3A9A3:loc_FFF3A9A3
  FFF3A9BC  02                rts
