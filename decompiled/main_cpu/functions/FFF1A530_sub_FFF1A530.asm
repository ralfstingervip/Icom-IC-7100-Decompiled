; ============================================================================
; Function: sub_FFF1A530
; Address:  0xFFF1A530 - 0xFFF1A551 (size=33 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C87C (sub_FFF1C774) [Code_Near_Call]
; ============================================================================

sub_FFF1A530:
  ; XREF IN: 0xFFF1C87C(Code_Near_Call)
  FFF1A530  FB1242C10000      mov.l   #byte_C142, r1  ; XREF OUT: 0x0000C142:byte_C142
  FFF1A536  FB22B7AFF9FF      mov.l   #unk_FFF9AFB7, r2  ; XREF OUT: 0xFFF9AFB7:unk_FFF9AFB7
  FFF1A53C  66F3              mov.l   #0Fh, r3
  FFF1A53E  7F8F              smovf
  FFF1A540  FB1251C10000      mov.l   #byte_C151, r1  ; XREF OUT: 0x0000C151:byte_C151
  FFF1A546  FB22C6AFF9FF      mov.l   #unk_FFF9AFC6, r2  ; XREF OUT: 0xFFF9AFC6:unk_FFF9AFC6
  FFF1A54C  6683              mov.l   #8, r3
  FFF1A54E  7F8F              smovf
  FFF1A550  02                rts
