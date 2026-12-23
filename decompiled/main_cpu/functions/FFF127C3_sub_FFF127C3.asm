; ============================================================================
; Function: sub_FFF127C3
; Address:  0xFFF127C3 - 0xFFF1281D (size=90 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1290C (sub_FFF1268F) [Code_Near_Call]
;   <- 0xFFF1291B (sub_FFF1268F) [Code_Near_Call]
; ============================================================================

sub_FFF127C3:
  ; XREF IN: 0xFFF1290C(Code_Near_Call), 0xFFF1291B(Code_Near_Call)
  FFF127C3  5B11              movu.b  r1, r1
  FFF127C5  5B33              movu.b  r3, r3
  FFF127C7  FB522886F9FF      mov.l   #unk_FFF98628, r5  ; XREF OUT: 0xFFF98628:unk_FFF98628
  FFF127CD  FEC154            movu.b  [r1, r5], r4
  FFF127D0  6103              cmp     #0, r3
  FFF127D2  10                beq.s   loc_FFF127DA  ; XREF OUT: 0xFFF127DA:loc_FFF127DA
  FFF127D3  6191              cmp     #9, r1
  FFF127D5  1D                bne.s   loc_FFF127DA  ; XREF OUT: 0xFFF127DA:loc_FFF127DA
  FFF127D6  6604              mov.l   #0, r4
  FFF127D8  2E42              bra.b   loc_FFF1281A  ; XREF OUT: 0xFFF1281A:loc_FFF1281A
loc_FFF127DA:
  ; XREF IN: 0xFFF127D2(Code_Near_Jump), 0xFFF127D5(Code_Near_Jump)
  FFF127DA  6171              cmp     #7, r1
  FFF127DC  213E              bne.b   loc_FFF1281A  ; XREF OUT: 0xFFF1281A:loc_FFF1281A
  FFF127DE  5B22              movu.b  r2, r2
  FFF127E0  6102              cmp     #0, r2
  FFF127E2  13                beq.s   loc_FFF127E5  ; XREF OUT: 0xFFF127E5:loc_FFF127E5
  FFF127E3  66B4              mov.l   #0Bh, r4
loc_FFF127E5:
  ; XREF IN: 0xFFF127E2(Code_Near_Jump)
  FFF127E5  FB22B3C20000      mov.l   #byte_C2B3, r2  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF127EB  592572            movu.b  72h[r2], r5
  FFF127EE  6105              cmp     #0, r5
  FFF127F0  202A              beq.b   loc_FFF1281A  ; XREF OUT: 0xFFF1281A:loc_FFF1281A
  FFF127F2  6103              cmp     #0, r3
  FFF127F4  200E              beq.b   loc_FFF12802  ; XREF OUT: 0xFFF12802:loc_FFF12802
  FFF127F6  FB523AAA0000      mov.l   #byte_AA3A, r5  ; XREF OUT: 0x0000AA3A:byte_AA3A
  FFF127FC  F454              btst    #4, [r5].b
  FFF127FE  211A              bne.b   loc_FFF12818  ; XREF OUT: 0xFFF12818:loc_FFF12818
  FFF12800  2E1A              bra.b   loc_FFF1281A  ; XREF OUT: 0xFFF1281A:loc_FFF1281A
loc_FFF12802:
  ; XREF IN: 0xFFF127F4(Code_Near_Jump)
  FFF12802  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF12808  F55709            btst    #7, 9[r5].b
  FFF1280B  200F              beq.b   loc_FFF1281A  ; XREF OUT: 0xFFF1281A:loc_FFF1281A
  FFF1280D  FB328A8D0000      mov.l   #byte_8D8A, r3  ; XREF OUT: 0x00008D8A:byte_8D8A
  FFF12813  B0BD              movu.b  3[r3], r5
  FFF12815  6105              cmp     #0, r5
  FFF12817  1B                bne.s   loc_FFF1281A  ; XREF OUT: 0xFFF1281A:loc_FFF1281A
loc_FFF12818:
  ; XREF IN: 0xFFF127FE(Code_Near_Jump)
  FFF12818  66D4              mov.l   #0Dh, r4
loc_FFF1281A:
  ; XREF IN: 0xFFF127D8(Code_Near_Jump), 0xFFF127DC(Code_Near_Jump), 0xFFF127F0(Code_Near_Jump), 0xFFF12800(Code_Near_Jump), 0xFFF1280B(Code_Near_Jump), 0xFFF12817(Code_Near_Jump)
  FFF1281A  EF41              mov.l   r4, r1
  FFF1281C  02                rts
