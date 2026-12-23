; ============================================================================
; Function: sub_FFF3F4EB
; Address:  0xFFF3F4EB - 0xFFF3F511 (size=70 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF1BD8B (sub_FFF1B9B1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF3F4EB..0xFFF3F511 ---
sub_FFF3F4EB:
  ; XREF IN: 0xFFF1BD8B(Code_Near_Call)
  FFF3F4EB  6E68              pushm   r6-r8
  FFF3F4ED  6638              mov.l   #3, r8
  FFF3F4EF  6607              mov.l   #0, r7
  FFF3F4F1  FB62BACBF9FF      mov.l   #unk_FFF9CBBA, r6  ; XREF OUT: 0xFFF9CBBA:unk_FFF9CBBA
loc_FFF3F4F7:
  ; XREF IN: 0xFFF3F509(Code_Near_Jump)
  FFF3F4F7  FB12EAD50000      mov.l   #byte_D5EA, r1  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF3F4FD  4B71              add     r7, r1
  FFF3F4FF  6673              mov.l   #7, r3
  FFF3F501  EF62              mov.l   r6, r2
  FFF3F503  7F8F              smovf
  FFF3F505  6277              add     #7, r7
  FFF3F507  6018              sub     #1, r8
  FFF3F509  21EE              bne.b   loc_FFF3F4F7  ; XREF OUT: 0xFFF3F4F7:loc_FFF3F4F7
  FFF3F50B  6F68              popm    r6-r8
  FFF3F50D  04B756FC          bra.a   loc_FFF04BC4  ; XREF OUT: 0xFFF04BC4:loc_FFF04BC4
; --- Chunk 0xFFF04BC4..0xFFF04BE4 ---
loc_FFF04BC4:
  ; XREF IN: 0xFFF3F50D(Code_Near_Jump)
  FFF04BC4  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF04BCA  B251              movu.b  8[r5], r1
  FFF04BCC  64F1              and     #0Fh, r1
  FFF04BCE  05AB9800          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF04BD2  FB4293C10000      mov.l   #byte_C193, r4  ; XREF OUT: 0x0000C193:byte_C193
  FFF04BD8  FEC145            movu.b  [r1, r4], r5
  FFF04BDB  FB42FFD50000      mov.l   #byte_D5FF, r4  ; XREF OUT: 0x0000D5FF:byte_D5FF
  FFF04BE1  C345              mov.b   r5, [r4]
  FFF04BE3  02                rts
