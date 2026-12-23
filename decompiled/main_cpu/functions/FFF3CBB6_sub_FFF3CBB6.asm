; ============================================================================
; Function: sub_FFF3CBB6
; Address:  0xFFF3CBB6 - 0xFFF3CBBA (size=52 bytes, chunks=4)
; Callers (17):
;   <- 0xFFF3CBBC (sub_FFF3CBBA) [Code_Near_Jump]
;   <- 0xFFF3CBC0 (sub_FFF3CBBE) [Code_Near_Jump]
;   <- 0xFFF3CBC4 (sub_FFF3CBC2) [Code_Near_Jump]
;   <- 0xFFF3CBC8 (sub_FFF3CBC6) [Code_Near_Jump]
;   <- 0xFFF3CBCC (sub_FFF3CBCA) [Code_Near_Jump]
;   <- 0xFFF3CBD0 (sub_FFF3CBCE) [Code_Near_Jump]
;   <- 0xFFF3CBD4 (sub_FFF3CBD2) [Code_Near_Jump]
;   <- 0xFFF3CBD8 (sub_FFF3CBD6) [Code_Near_Jump]
;   <- 0xFFF3CBDC (sub_FFF3CBDA) [Code_Near_Jump]
;   <- 0xFFF3CBE0 (sub_FFF3CBDE) [Code_Near_Jump]
;   <- 0xFFF3CBE4 (sub_FFF3CBE2) [Code_Near_Jump]
;   <- 0xFFF3CBE8 (sub_FFF3CBE6) [Code_Near_Jump]
;   <- 0xFFF3CBEC (sub_FFF3CBEA) [Code_Near_Jump]
;   <- 0xFFF3CBF0 (sub_FFF3CBEE) [Code_Near_Jump]
;   <- 0xFFF3CBF4 (sub_FFF3CBF2) [Code_Near_Jump]
;   <- 0xFFF3CBF9 (sub_FFF3CBF6) [Code_Near_Jump]
;   <- 0xFFF3CBFE (sub_FFF3CBFB) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF3E87B (sub_FFF3E87B) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF3CBB6..0xFFF3CBBA ---
sub_FFF3CBB6:
  ; XREF IN: 0xFFF83950(Data_Offset)
  FFF3CBB6  6601              mov.l   #0, r1
  FFF3CBB8  2EF8              bra.b   loc_FFF3CBB0  ; XREF OUT: 0xFFF3CBB0:loc_FFF3CBB0
; --- Chunk 0xFFF3CBB0..0xFFF3CBB6 ---
loc_FFF3CBB0:
  ; XREF IN: 0xFFF3CBB8(Code_Near_Jump), 0xFFF3CBBC(Code_Near_Jump), 0xFFF3CBC0(Code_Near_Jump), 0xFFF3CBC4(Code_Near_Jump), 0xFFF3CBC8(Code_Near_Jump), 0xFFF3CBCC(Code_Near_Jump), 0xFFF3CBD0(Code_Near_Jump), 0xFFF3CBD4(Code_Near_Jump), ... (+10)
  FFF3CBB0  5B11              movu.b  r1, r1
  FFF3CBB2  048C1800          bra.a   loc_FFF3E43E  ; XREF OUT: 0xFFF3E43E:loc_FFF3E43E
; --- Chunk 0xFFF3E356..0xFFF3E37B ---
loc_FFF3E356:
  ; XREF IN: 0xFFF3E440(Code_Near_Jump)
  FFF3E356  7EA6              push.l  r6
  FFF3E358  5B16              movu.b  r1, r6
  FFF3E35A  FB22E4CAF9FF      mov.l   #unk_FFF9CAE4, r2  ; XREF OUT: 0xFFF9CAE4:unk_FFF9CAE4
  FFF3E360  EF61              mov.l   r6, r1
  FFF3E362  391905            bsr.w   sub_FFF3E87B  ; XREF OUT: 0xFFF3E87B:sub_FFF3E87B
  FFF3E365  FB42F8090000      mov.l   #byte_9F8, r4  ; XREF OUT: 0x000009F8:byte_9F8
  FFF3E36B  454614            cmp     14h[r4], r6
  FFF3E36E  1A                bne.s   loc_FFF3E378  ; XREF OUT: 0xFFF3E378:loc_FFF3E378
  FFF3E36F  FB52F8090000      mov.l   #byte_9F8, r5  ; XREF OUT: 0x000009F8:byte_9F8
  FFF3E375  F15618            bset    #6, 18h[r5].b
loc_FFF3E378:
  ; XREF IN: 0xFFF3E36E(Code_Near_Jump)
  FFF3E378  3F6601            rtsd    #4, r6-r6
; --- Chunk 0xFFF3E43E..0xFFF3E443 ---
loc_FFF3E43E:
  ; XREF IN: 0xFFF3CBB2(Code_Near_Jump)
  FFF3E43E  5B11              movu.b  r1, r1
  FFF3E440  3816FF            bra.w   loc_FFF3E356  ; XREF OUT: 0xFFF3E356:loc_FFF3E356
