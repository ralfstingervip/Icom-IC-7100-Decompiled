; ============================================================================
; Function: sub_FFF3E9C7
; Address:  0xFFF3E9C7 - 0xFFF3EA12 (size=75 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1C831 (sub_FFF1C774) [Code_Near_Call]
;   <- 0xFFF1C943 (sub_FFF1C924) [Code_Near_Jump]
; Callees (4):
;   -> 0xFFF3F4D5 (sub_FFF3F4D5) [Code_Near_Call]
;   -> 0xFFF29C03 (sub_FFF29C03) [Code_Near_Call]
;   -> 0xFFF2997A (sub_FFF2997A) [Code_Near_Call]
;   -> 0xFFF2997A (sub_FFF2997A) [Code_Near_Jump]
; ============================================================================

sub_FFF3E9C7:
  ; XREF IN: 0xFFF1C831(Code_Near_Call), 0xFFF1C943(Code_Near_Jump)
  FFF3E9C7  7EA6              push.l  r6
  FFF3E9C9  FB2209CBF9FF      mov.l   #(a10k50k100k500k+14h), r2; ""  ; XREF OUT: 0xFFF9CB09
  FFF3E9CF  FB120BD40000      mov.l   #byte_D40B, r1  ; XREF OUT: 0x0000D40B:byte_D40B
  FFF3E9D5  754349            mov.l   #49h, r3 ; 'I'
  FFF3E9D8  7F8F              smovf
  FFF3E9DA  FB620CD40000      mov.l   #byte_D40C, r6  ; XREF OUT: 0x0000D40C:byte_D40C
  FFF3E9E0  EC61              mov.l   [r6], r1
  FFF3E9E2  39F30A            bsr.w   sub_FFF3F4D5  ; XREF OUT: 0xFFF3F4D5:sub_FFF3F4D5
  FFF3E9E5  051EB2FE          bsr.a   sub_FFF29C03  ; XREF OUT: 0xFFF29C03:sub_FFF29C03
  FFF3E9E9  71650A            add     #0Ah, r6, r5
  FFF3E9EC  E351              mov.l   r1, [r5]
  FFF3E9EE  AA69              mov.l   24h[r6], r1
  FFF3E9F0  39E50A            bsr.w   sub_FFF3F4D5  ; XREF OUT: 0xFFF3F4D5:sub_FFF3F4D5
  FFF3E9F3  0510B2FE          bsr.a   sub_FFF29C03  ; XREF OUT: 0xFFF29C03:sub_FFF29C03
  FFF3E9F7  71652E            add     #2Eh, r6, r5 ; '.'
  FFF3E9FA  E351              mov.l   r1, [r5]
  FFF3E9FC  FB12BBBD0000      mov.l   #byte_BDBB, r1  ; XREF OUT: 0x0000BDBB:byte_BDBB
  FFF3EA02  0578AFFE          bsr.a   sub_FFF2997A  ; XREF OUT: 0xFFF2997A:sub_FFF2997A
  FFF3EA06  FB12C7BD0000      mov.l   #byte_BDC7, r1  ; XREF OUT: 0x0000BDC7:byte_BDC7
  FFF3EA0C  7EB6              pop     r6
  FFF3EA0E  046CAFFE          bra.a   sub_FFF2997A  ; XREF OUT: 0xFFF2997A:sub_FFF2997A
