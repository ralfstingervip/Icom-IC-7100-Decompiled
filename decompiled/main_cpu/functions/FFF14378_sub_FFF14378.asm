; ============================================================================
; Function: sub_FFF14378
; Address:  0xFFF14378 - 0xFFF143A6 (size=46 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF14437 (sub_FFF143A6) [Code_Near_Jump]
; ============================================================================

sub_FFF14378:
  ; XREF IN: 0xFFF14437(Code_Near_Jump)
  FFF14378  6603              mov.l   #0, r3
  FFF1437A  6662              mov.l   #6, r2
  FFF1437C  FB42C8E4F7FF      mov.l   #unk_FFF7E4C8, r4  ; XREF OUT: 0xFFF7E4C8:unk_FFF7E4C8
loc_FFF14382:
  ; XREF IN: 0xFFF14392(Code_Near_Jump)
  FFF14382  EC45              mov.l   [r4], r5
  FFF14384  5F33              movu.w  r3, r3
  FFF14386  71551F            add     #1Fh, r5, r5
  FFF14389  6855              shlr    #5, r5
  FFF1438B  4B53              add     r5, r3
  FFF1438D  714410            add     #10h, r4, r4
  FFF14390  6012              sub     #1, r2
  FFF14392  21F0              bne.b   loc_FFF14382  ; XREF OUT: 0xFFF14382:loc_FFF14382
  FFF14394  5F33              movu.w  r3, r3
  FFF14396  FB5A8A02          mov.l   #28Ah, r5
  FFF1439A  FC2735            divu    r3, r5
  FFF1439D  FB42BA8D0000      mov.l   #byte_8DBA, r4  ; XREF OUT: 0x00008DBA:byte_8DBA
  FFF143A3  C345              mov.b   r5, [r4]
  FFF143A5  02                rts
