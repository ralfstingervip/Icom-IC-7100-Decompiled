; ============================================================================
; Function: sub_FFF5CDFA
; Address:  0xFFF5CDFA - 0xFFF5CE59 (size=95 bytes, chunks=1)
; Callers (42):
;   <- 0xFFF5D121 (sub_FFF5D118) [Code_Near_Call]
;   <- 0xFFF5D153 (sub_FFF5D14A) [Code_Near_Call]
;   <- 0xFFF5D237 (sub_FFF5D22B) [Code_Near_Call]
;   <- 0xFFF5D489 (sub_FFF5D47F) [Code_Near_Call]
;   <- 0xFFF5D5F1 (sub_FFF5D5D6) [Code_Near_Call]
;   <- 0xFFF5D64E (sub_FFF5D642) [Code_Near_Call]
;   <- 0xFFF5D74E (sub_FFF5D742) [Code_Near_Call]
;   <- 0xFFF5D85B (sub_FFF5D853) [Code_Near_Call]
;   <- 0xFFF5DFB4 (sub_FFF5DFAA) [Code_Near_Call]
;   <- 0xFFF5E04C (sub_FFF5E035) [Code_Near_Call]
;   <- 0xFFF5E57D (sub_FFF5E522) [Code_Near_Call]
;   <- 0xFFF5E7E0 (sub_FFF5E7DB) [Code_Near_Call]
;   <- 0xFFF5E944 (sub_FFF5E93F) [Code_Near_Call]
;   <- 0xFFF5E961 (sub_FFF5E95A) [Code_Near_Call]
;   <- 0xFFF5EE90 (sub_FFF5EE5C) [Code_Near_Call]
;   <- 0xFFF5EED9 (sub_FFF5EED2) [Code_Near_Call]
;   <- 0xFFF5F05D (sub_FFF5F01A) [Code_Near_Call]
;   <- 0xFFF5F135 (sub_FFF5F01A) [Code_Near_Call]
;   <- 0xFFF5F205 (sub_FFF5F1C9) [Code_Near_Call]
;   <- 0xFFF5F574 (sub_FFF5F562) [Code_Near_Call]
;   <- 0xFFF5F5A0 (sub_FFF5F58E) [Code_Near_Call]
;   <- 0xFFF5FDCD (sub_FFF5FD3D) [Code_Near_Call]
;   <- 0xFFF5FE5E (sub_FFF5FD3D) [Code_Near_Call]
;   <- 0xFFF62887 (sub_FFF62879) [Code_Near_Call]
;   <- 0xFFF62DC6 (sub_FFF62DB2) [Code_Near_Call]
;   <- 0xFFF62E86 (sub_FFF62DB2) [Code_Near_Call]
;   <- 0xFFF632C8 (sub_FFF632BA) [Code_Near_Call]
;   <- 0xFFF63439 (sub_FFF63429) [Code_Near_Call]
;   <- 0xFFF635D9 (sub_FFF6357E) [Code_Near_Call]
;   <- 0xFFF6372F (sub_FFF636E1) [Code_Near_Call]
;   <- 0xFFF63E81 (sub_FFF63E27) [Code_Near_Call]
;   <- 0xFFF641FC (sub_FFF641EA) [Code_Near_Call]
;   <- 0xFFF6439A (sub_FFF6438C) [Code_Near_Call]
;   <- 0xFFF6538C (sub_FFF652BD) [Code_Near_Call]
;   <- 0xFFF6D4AC (sub_FFF6D3AB) [Code_Near_Call]
;   <- 0xFFF6D5D5 (sub_FFF6D59D) [Code_Near_Call]
;   <- 0xFFF6DE8C (sub_FFF6E395) [Code_Near_Call]
;   <- 0xFFF6E81B (sub_FFF6E71A) [Code_Near_Call]
;   <- 0xFFF6E944 (sub_FFF6E90C) [Code_Near_Call]
;   <- 0xFFF6F908 (sub_FFF6F81B) [Code_Near_Call]
;   <- 0xFFF6FACE (sub_FFF6F9FF) [Code_Near_Call]
;   <- 0xFFF6FC67 (sub_FFF6FC00) [Code_Near_Call]
; ============================================================================

sub_FFF5CDFA:
  ; XREF IN: 0xFFF5D121(Code_Near_Call), 0xFFF5D153(Code_Near_Call), 0xFFF5D237(Code_Near_Call), 0xFFF5D489(Code_Near_Call), 0xFFF5D5F1(Code_Near_Call), 0xFFF5D64E(Code_Near_Call), 0xFFF5D74E(Code_Near_Call), 0xFFF5D85B(Code_Near_Call), ... (+34)
  FFF5CDFA  7EA6              push.l  r6
  FFF5CDFC  754338            mov.l   #38h, r3 ; '8'
  FFF5CDFF  6602              mov.l   #0, r2
  FFF5CE01  EF16              mov.l   r1, r6
  FFF5CE03  7F88              sstr.b
  FFF5CE05  FB4230140000      mov.l   #byte_1430, r4  ; XREF OUT: 0x00001430:byte_1430
  FFF5CE0B  E44605            mov.l   [r4], 14h[r6]
  FFF5CE0E  FB4234140000      mov.l   #byte_1434, r4  ; XREF OUT: 0x00001434:byte_1434
  FFF5CE14  E44606            mov.l   [r4], 18h[r6]
  FFF5CE17  FB4238140000      mov.l   #byte_1438, r4  ; XREF OUT: 0x00001438:byte_1438
  FFF5CE1D  E44607            mov.l   [r4], 1Ch[r6]
  FFF5CE20  FB423C140000      mov.l   #byte_143C, r4  ; XREF OUT: 0x0000143C:byte_143C
  FFF5CE26  E44608            mov.l   [r4], 20h[r6]
  FFF5CE29  FB4210180000      mov.l   #byte_1810, r4  ; XREF OUT: 0x00001810:byte_1810
  FFF5CE2F  E44609            mov.l   [r4], 24h[r6]
  FFF5CE32  FB4240140000      mov.l   #byte_1440, r4  ; XREF OUT: 0x00001440:byte_1440
  FFF5CE38  E4460A            mov.l   [r4], 28h[r6]
  FFF5CE3B  FB4244140000      mov.l   #byte_1444, r4  ; XREF OUT: 0x00001444:byte_1444
  FFF5CE41  E4460B            mov.l   [r4], 2Ch[r6]
  FFF5CE44  FB4248140000      mov.l   #byte_1448, r4  ; XREF OUT: 0x00001448:byte_1448
  FFF5CE4A  E4460C            mov.l   [r4], 30h[r6]
  FFF5CE4D  FB424C140000      mov.l   #byte_144C, r4  ; XREF OUT: 0x0000144C:byte_144C
  FFF5CE53  E4460D            mov.l   [r4], 34h[r6]
  FFF5CE56  3F6601            rtsd    #4, r6-r6
