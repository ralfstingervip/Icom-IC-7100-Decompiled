; ============================================================================
; Function: sub_FFF435B5
; Address:  0xFFF435B5 - 0xFFF4361A (size=101 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF07BB3 (sub_FFF07B3A) [Code_Near_Call]
;   <- 0xFFF07CFF (sub_FFF07CB4) [Code_Near_Call]
;   <- 0xFFF07DB4 (sub_FFF07CB4) [Code_Near_Call]
;   <- 0xFFF07E9B (sub_FFF07E0E) [Code_Near_Call]
;   <- 0xFFF1C937 (sub_FFF1C924) [Code_Near_Call]
;   <- 0xFFF21DF0 (sub_FFF21EF0) [Code_Near_Call]
;   <- 0xFFF21FC4 (sub_FFF21F5D) [Code_Near_Call]
;   <- 0xFFF23B5C (sub_FFF23B50) [Code_Near_Call]
;   <- 0xFFF383E5 (sub_FFF383DE) [Code_Near_Call]
;   <- 0xFFF3F7A6 (sub_FFF3F790) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
;   -> 0xFFF43768 (sub_FFF43768) [Code_Near_Call]
;   -> 0xFFF4384F (sub_FFF4384F) [Code_Near_Call]
;   -> 0xFFF3EF09 (sub_FFF3EF09) [Code_Near_Call]
;   -> 0xFFF4C9E2 (sub_FFF4C9E2) [Code_Near_Call]
;   -> 0xFFF3EFFB (sub_FFF3EFFB) [Code_Near_Jump]
; ============================================================================

sub_FFF435B5:
  ; XREF IN: 0xFFF07BB3(Code_Near_Call), 0xFFF07CFF(Code_Near_Call), 0xFFF07DB4(Code_Near_Call), 0xFFF07E9B(Code_Near_Call), 0xFFF1C937(Code_Near_Call), 0xFFF21DF0(Code_Near_Call), 0xFFF21FC4(Code_Near_Call), 0xFFF23B5C(Code_Near_Call), ... (+2)
  FFF435B5  05D66BFF          bsr.a   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
  FFF435B9  FBF206BC0000      mov.l   #byte_BC06, r15  ; XREF OUT: 0x0000BC06:byte_BC06
  FFF435BF  FAF42E0300        mov.b   #0, 32Eh[r15]
  FFF435C4  39A401            bsr.w   sub_FFF43768  ; XREF OUT: 0xFFF43768:sub_FFF43768
  FFF435C7  FB22B9BB0000      mov.l   #byte_BBB9, r2  ; XREF OUT: 0x0000BBB9:byte_BBB9
  FFF435CD  FB12BED30000      mov.l   #byte_D3BE, r1  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF435D3  754349            mov.l   #49h, r3 ; 'I'
  FFF435D6  7F8F              smovf
  FFF435D8  FB4202BC0000      mov.l   #byte_BC02, r4  ; XREF OUT: 0x0000BC02:byte_BC02
  FFF435DE  FB5207D40000      mov.l   #byte_D407, r5  ; XREF OUT: 0x0000D407:byte_D407
  FFF435E4  E045              mov.l   [r4], [r5]
  FFF435E6  FB12A3BD0000      mov.l   #byte_BDA3, r1  ; XREF OUT: 0x0000BDA3:byte_BDA3
  FFF435EC  FB2203BE0000      mov.l   #byte_BE03, r2  ; XREF OUT: 0x0000BE03:byte_BE03
  FFF435F2  754318            mov.l   #18h, r3
  FFF435F5  7F8F              smovf
  FFF435F7  6601              mov.l   #0, r1
  FFF435F9  395602            bsr.w   sub_FFF4384F  ; XREF OUT: 0xFFF4384F:sub_FFF4384F
  FFF435FC  050DB9FF          bsr.a   sub_FFF3EF09  ; XREF OUT: 0xFFF3EF09:sub_FFF3EF09
  FFF43600  FBF206BC0000      mov.l   #byte_BC06, r15  ; XREF OUT: 0x0000BC06:byte_BC06
  FFF43606  58F5              movu.b  [r15], r5
  FFF43608  6105              cmp     #0, r5
  FFF4360A  200F              beq.b   loc_FFF43619  ; XREF OUT: 0xFFF43619:loc_FFF43619
  FFF4360C  05D69300          bsr.a   sub_FFF4C9E2  ; XREF OUT: 0xFFF4C9E2:sub_FFF4C9E2
  FFF43610  6101              cmp     #0, r1
  FFF43612  1F                bne.s   loc_FFF43619  ; XREF OUT: 0xFFF43619:loc_FFF43619
  FFF43613  6611              mov.l   #1, r1
  FFF43615  04E6B9FF          bra.a   sub_FFF3EFFB  ; XREF OUT: 0xFFF3EFFB:sub_FFF3EFFB
loc_FFF43619:
  ; XREF IN: 0xFFF4360A(Code_Near_Jump), 0xFFF43612(Code_Near_Jump)
  FFF43619  02                rts
