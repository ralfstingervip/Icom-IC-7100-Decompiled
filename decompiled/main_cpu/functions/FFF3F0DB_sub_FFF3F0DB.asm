; ============================================================================
; Function: sub_FFF3F0DB
; Address:  0xFFF3F0DB - 0xFFF3F175 (size=154 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF36852 (sub_FFF367FC) [Code_Near_Jump]
;   <- 0xFFF36D87 (sub_FFF36D5D) [Code_Near_Call]
;   <- 0xFFF36DC3 (sub_FFF36D8F) [Code_Near_Jump]
; Callees (4):
;   -> 0xFFF3C3AD (sub_FFF3C3AD) [Code_Near_Call]
;   -> 0xFFF3EF15 (sub_FFF3EF15) [Code_Near_Call]
;   -> 0xFFF3EFC1 (sub_FFF3EFC1) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF3F0DB:
  ; XREF IN: 0xFFF36852(Code_Near_Jump), 0xFFF36D87(Code_Near_Call), 0xFFF36DC3(Code_Near_Jump)
  FFF3F0DB  6E67              pushm   r6-r7
  FFF3F0DD  5B26              movu.b  r2, r6
  FFF3F0DF  5B17              movu.b  r1, r7
  FFF3F0E1  6106              cmp     #0, r6
  FFF3F0E3  2048              beq.b   loc_FFF3F12B  ; XREF OUT: 0xFFF3F12B:loc_FFF3F12B
  FFF3F0E5  FB226CBB0000      mov.l   #byte_BB6C, r2  ; XREF OUT: 0x0000BB6C:byte_BB6C
  FFF3F0EB  FB12BED30000      mov.l   #byte_D3BE, r1  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3F0F1  754349            mov.l   #49h, r3 ; 'I'
  FFF3F0F4  7F8F              smovf
  FFF3F0F6  FB42B5BB0000      mov.l   #byte_BBB5, r4  ; XREF OUT: 0x0000BBB5:byte_BBB5
  FFF3F0FC  FB5207D40000      mov.l   #byte_D407, r5  ; XREF OUT: 0x0000D407:byte_D407
  FFF3F102  E045              mov.l   [r4], [r5]
  FFF3F104  FB12A3BD0000      mov.l   #byte_BDA3, r1  ; XREF OUT: 0x0000BDA3:byte_BDA3
  FFF3F10A  FB22EBBD0000      mov.l   #byte_BDEB, r2  ; XREF OUT: 0x0000BDEB:byte_BDEB
  FFF3F110  754318            mov.l   #18h, r3
  FFF3F113  7F8F              smovf
  FFF3F115  FB4233BF0000      mov.l   #byte_BF33, r4  ; XREF OUT: 0x0000BF33:byte_BF33
  FFF3F11B  F84400            mov.b   #0, [r4]
  FFF3F11E  EF71              mov.l   r7, r1
  FFF3F120  EF62              mov.l   r6, r2
  FFF3F122  058BD2FF          bsr.a   sub_FFF3C3AD  ; XREF OUT: 0xFFF3C3AD:sub_FFF3C3AD
  FFF3F126  39EFFD            bsr.w   sub_FFF3EF15  ; XREF OUT: 0xFFF3EF15:sub_FFF3EF15
  FFF3F129  2E46              bra.b   loc_FFF3F16F  ; XREF OUT: 0xFFF3F16F:loc_FFF3F16F
loc_FFF3F12B:
  ; XREF IN: 0xFFF3F0E3(Code_Near_Jump)
  FFF3F12B  FB22BED30000      mov.l   #byte_D3BE, r2  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3F131  FB126CBB0000      mov.l   #byte_BB6C, r1  ; XREF OUT: 0x0000BB6C:byte_BB6C
  FFF3F137  754349            mov.l   #49h, r3 ; 'I'
  FFF3F13A  7F8F              smovf
  FFF3F13C  FB4207D40000      mov.l   #byte_D407, r4  ; XREF OUT: 0x0000D407:byte_D407
  FFF3F142  FB52B5BB0000      mov.l   #byte_BBB5, r5  ; XREF OUT: 0x0000BBB5:byte_BBB5
  FFF3F148  E045              mov.l   [r4], [r5]
  FFF3F14A  FB12EBBD0000      mov.l   #byte_BDEB, r1  ; XREF OUT: 0x0000BDEB:byte_BDEB
  FFF3F150  FB22A3BD0000      mov.l   #byte_BDA3, r2  ; XREF OUT: 0x0000BDA3:byte_BDA3
  FFF3F156  754318            mov.l   #18h, r3
  FFF3F159  7F8F              smovf
  FFF3F15B  FB4233BF0000      mov.l   #byte_BF33, r4  ; XREF OUT: 0x0000BF33:byte_BF33
  FFF3F161  F84401            mov.b   #1, [r4]
  FFF3F164  EF71              mov.l   r7, r1
  FFF3F166  EF62              mov.l   r6, r2
  FFF3F168  0545D2FF          bsr.a   sub_FFF3C3AD  ; XREF OUT: 0xFFF3C3AD:sub_FFF3C3AD
  FFF3F16C  3955FE            bsr.w   sub_FFF3EFC1  ; XREF OUT: 0xFFF3EFC1:sub_FFF3EFC1
loc_FFF3F16F:
  ; XREF IN: 0xFFF3F129(Code_Near_Jump)
  FFF3F16F  6F67              popm    r6-r7
  FFF3F171  047402FD          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
