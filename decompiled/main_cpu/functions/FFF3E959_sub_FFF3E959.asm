; ============================================================================
; Function: sub_FFF3E959
; Address:  0xFFF3E959 - 0xFFF3E9C7 (size=110 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1C82D (sub_FFF1C774) [Code_Near_Call]
;   <- 0xFFF1C93F (sub_FFF1C924) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF3F4D5 (sub_FFF3F4D5) [Code_Near_Call]
;   -> 0xFFF29C03 (sub_FFF29C03) [Code_Near_Call]
;   -> 0xFFF2997A (sub_FFF2997A) [Code_Near_Call]
; ============================================================================

sub_FFF3E959:
  ; XREF IN: 0xFFF1C82D(Code_Near_Call), 0xFFF1C93F(Code_Near_Call)
  FFF3E959  7EA6              push.l  r6
  FFF3E95B  FB2209CBF9FF      mov.l   #(a10k50k100k500k+14h), r2; ""  ; XREF OUT: 0xFFF9CB09
  FFF3E961  FB12BED30000      mov.l   #byte_D3BE, r1  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3E967  754349            mov.l   #49h, r3 ; 'I'
  FFF3E96A  7F8F              smovf
  FFF3E96C  FB4252CBF9FF      mov.l   #unk_FFF9CB52, r4  ; XREF OUT: 0xFFF9CB52:unk_FFF9CB52
  FFF3E972  FB5207D40000      mov.l   #byte_D407, r5  ; XREF OUT: 0x0000D407:byte_D407
  FFF3E978  E045              mov.l   [r4], [r5]
  FFF3E97A  FB62BFD30000      mov.l   #byte_D3BF, r6  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF3E980  EC61              mov.l   [r6], r1
  FFF3E982  39530B            bsr.w   sub_FFF3F4D5  ; XREF OUT: 0xFFF3F4D5:sub_FFF3F4D5
  FFF3E985  057EB2FE          bsr.a   sub_FFF29C03  ; XREF OUT: 0xFFF29C03:sub_FFF29C03
  FFF3E989  71650A            add     #0Ah, r6, r5
  FFF3E98C  E351              mov.l   r1, [r5]
  FFF3E98E  AA69              mov.l   24h[r6], r1
  FFF3E990  39450B            bsr.w   sub_FFF3F4D5  ; XREF OUT: 0xFFF3F4D5:sub_FFF3F4D5
  FFF3E993  0570B2FE          bsr.a   sub_FFF29C03  ; XREF OUT: 0xFFF29C03:sub_FFF29C03
  FFF3E997  71652E            add     #2Eh, r6, r5 ; '.'
  FFF3E99A  E351              mov.l   r1, [r5]
  FFF3E99C  FB12A3BD0000      mov.l   #byte_BDA3, r1  ; XREF OUT: 0x0000BDA3:byte_BDA3
  FFF3E9A2  05D8AFFE          bsr.a   sub_FFF2997A  ; XREF OUT: 0xFFF2997A:sub_FFF2997A
  FFF3E9A6  FB12AFBD0000      mov.l   #byte_BDAF, r1  ; XREF OUT: 0x0000BDAF:byte_BDAF
  FFF3E9AC  05CEAFFE          bsr.a   sub_FFF2997A  ; XREF OUT: 0xFFF2997A:sub_FFF2997A
  FFF3E9B0  6605              mov.l   #0, r5
  FFF3E9B2  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF3E9B8  CB45B105          mov.b   r5, 5B1h[r4]
  FFF3E9BC  FB42FBD90000      mov.l   #byte_D9FB, r4  ; XREF OUT: 0x0000D9FB:byte_D9FB
  FFF3E9C2  C345              mov.b   r5, [r4]
  FFF3E9C4  3F6601            rtsd    #4, r6-r6
