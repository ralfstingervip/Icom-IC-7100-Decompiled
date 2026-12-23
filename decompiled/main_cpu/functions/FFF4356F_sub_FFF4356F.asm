; ============================================================================
; Function: sub_FFF4356F
; Address:  0xFFF4356F - 0xFFF43573 (size=29 bytes, chunks=2)
; Callers (5):
;   <- 0xFFF43307 (sub_FFF43283) [Code_Near_Call]
;   <- 0xFFF433A9 (sub_FFF43325) [Code_Near_Call]
;   <- 0xFFF433F2 (sub_FFF43325) [Code_Near_Call]
;   <- 0xFFF43443 (sub_FFF4341F) [Code_Near_Call]
;   <- 0xFFF4443D (sub_FFF4440A) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF183BD (sub_FFF183BD) [Code_Near_Call]
;   -> 0xFFF183D3 (sub_FFF183D3) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF4356F..0xFFF43573 ---
sub_FFF4356F:
  ; XREF IN: 0xFFF43307(Code_Near_Call), 0xFFF433A9(Code_Near_Call), 0xFFF433F2(Code_Near_Call), 0xFFF43443(Code_Near_Call), 0xFFF4443D(Code_Near_Call), 0xFFF08471(Data_Offset)
  FFF4356F  5B11              movu.b  r1, r1
  FFF43571  2EE5              bra.b   loc_FFF43556  ; XREF OUT: 0xFFF43556:loc_FFF43556
; --- Chunk 0xFFF43556..0xFFF4356F ---
loc_FFF43556:
  ; XREF IN: 0xFFF43571(Code_Near_Jump)
  FFF43556  FB52BBD50000      mov.l   #byte_D5BB, r5  ; XREF OUT: 0x0000D5BB:byte_D5BB
  FFF4355C  C351              mov.b   r1, [r5]
  FFF4355E  055F4EFD          bsr.a   sub_FFF183BD  ; XREF OUT: 0xFFF183BD:sub_FFF183BD
  FFF43562  05714EFD          bsr.a   sub_FFF183D3  ; XREF OUT: 0xFFF183D3:sub_FFF183D3
  FFF43566  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF4356C  F056              bset    #6, [r5].b
  FFF4356E  02                rts
