; ============================================================================
; Function: sub_FFF3F511
; Address:  0xFFF3F511 - 0xFFF3F546 (size=99 bytes, chunks=2)
; Callers (7):
;   <- 0xFFF0487C (sub_FFF04829) [Code_Near_Call]
;   <- 0xFFF1BD95 (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF21BBB (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF3E696 (sub_FFF3E674) [Code_Near_Call]
;   <- 0xFFF3EF40 (sub_FFF3EF3B) [Code_Near_Call]
;   <- 0xFFF41C5E (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF4274D (sub_FFF42747) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF3CF18 (sub_FFF3CF18) [Code_Near_Call]
;   -> 0xFFF3CF8C (sub_FFF3CF8C) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Call]
;   -> 0xFFF3F546 (sub_FFF3F546) [Code_Near_Call]
;   -> 0xFFF1A6AC (sub_FFF1A6AC) [Code_Near_Call]
;   -> 0xFFF04C1A (sub_FFF04C1A) [Code_Near_Call]
;   -> 0xFFF4DD8B (sub_FFF4DD8B) [Code_Near_Call]
;   -> 0xFFF43463 (sub_FFF43463) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF3F511..0xFFF3F546 ---
sub_FFF3F511:
  ; XREF IN: 0xFFF0487C(Code_Near_Call), 0xFFF1BD95(Code_Near_Call), 0xFFF21BBB(Code_Near_Call), 0xFFF3E696(Code_Near_Call), 0xFFF3EF40(Code_Near_Call), 0xFFF41C5E(Code_Near_Call), 0xFFF4274D(Code_Near_Call)
  FFF3F511  393500            bsr.w   sub_FFF3F546  ; XREF OUT: 0xFFF3F546:sub_FFF3F546
  FFF3F514  0598B1FD          bsr.a   sub_FFF1A6AC  ; XREF OUT: 0xFFF1A6AC:sub_FFF1A6AC
  FFF3F518  050257FC          bsr.a   sub_FFF04C1A  ; XREF OUT: 0xFFF04C1A:sub_FFF04C1A
  FFF3F51C  FB42BAD50000      mov.l   #byte_D5BA, r4  ; XREF OUT: 0x0000D5BA:byte_D5BA
  FFF3F522  5845              movu.b  [r4], r5
  FFF3F524  6105              cmp     #0, r5
  FFF3F526  1D                bne.s   loc_FFF3F52B  ; XREF OUT: 0xFFF3F52B:loc_FFF3F52B
  FFF3F527  0564E800          bsr.a   sub_FFF4DD8B  ; XREF OUT: 0xFFF4DD8B:sub_FFF4DD8B
loc_FFF3F52B:
  ; XREF IN: 0xFFF3F526(Code_Near_Jump)
  FFF3F52B  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF3F531  F452              btst    #2, [r5].b
  FFF3F533  210F              bne.b   loc_FFF3F542  ; XREF OUT: 0xFFF3F542:loc_FFF3F542
  FFF3F535  FB5216D60000      mov.l   #byte_D616, r5  ; XREF OUT: 0x0000D616:byte_D616
  FFF3F53B  F456              btst    #6, [r5].b
  FFF3F53D  1D                bne.s   loc_FFF3F542  ; XREF OUT: 0xFFF3F542:loc_FFF3F542
  FFF3F53E  05253F00          bsr.a   sub_FFF43463  ; XREF OUT: 0xFFF43463:sub_FFF43463
loc_FFF3F542:
  ; XREF IN: 0xFFF3F533(Code_Near_Jump), 0xFFF3F53D(Code_Near_Jump)
  FFF3F542  048DD9FF          bra.a   loc_FFF3CECF  ; XREF OUT: 0xFFF3CECF:loc_FFF3CECF
; --- Chunk 0xFFF3CECF..0xFFF3CEFD ---
loc_FFF3CECF:
  ; XREF IN: 0xFFF3F542(Code_Near_Jump)
  FFF3CECF  FB22A8360000      mov.l   #byte_36A8, r2  ; XREF OUT: 0x000036A8:byte_36A8
  FFF3CED5  B123              movu.b  4[r2], r3
  FFF3CED7  7553FF            cmp     #-1, r3
  FFF3CEDA  2022              beq.b   loc_FFF3CEFC  ; XREF OUT: 0xFFF3CEFC:loc_FFF3CEFC
  FFF3CEDC  FB42A8360000      mov.l   #byte_36A8, r4  ; XREF OUT: 0x000036A8:byte_36A8
  FFF3CEE2  B145              movu.b  4[r4], r5
  FFF3CEE4  4753              cmp     r5, r3
  FFF3CEE6  2016              beq.b   loc_FFF3CEFC  ; XREF OUT: 0xFFF3CEFC:loc_FFF3CEFC
  FFF3CEE8  8125              mov.b   r5, 4[r2]
  FFF3CEEA  392E00            bsr.w   sub_FFF3CF18  ; XREF OUT: 0xFFF3CF18:sub_FFF3CF18
  FFF3CEED  399F00            bsr.w   sub_FFF3CF8C  ; XREF OUT: 0xFFF3CF8C:sub_FFF3CF8C
  FFF3CEF0  05F524FD          bsr.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
  FFF3CEF4  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3CEFA  F054              bset    #4, [r5].b
loc_FFF3CEFC:
  ; XREF IN: 0xFFF3CEDA(Code_Near_Jump), 0xFFF3CEE6(Code_Near_Jump)
  FFF3CEFC  02                rts
