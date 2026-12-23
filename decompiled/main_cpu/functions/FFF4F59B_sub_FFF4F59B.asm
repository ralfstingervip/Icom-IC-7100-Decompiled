; ============================================================================
; Function: sub_FFF4F59B
; Address:  0xFFF4F59B - 0xFFF4F5D7 (size=60 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4A38D (sub_FFF4A2C6) [Code_Near_Call]
; ============================================================================

sub_FFF4F59B:
  ; XREF IN: 0xFFF4A38D(Code_Near_Call)
  FFF4F59B  7EA6              push.l  r6
  FFF4F59D  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF4F5A3  5B22              movu.b  r2, r2
  FFF4F5A5  EF16              mov.l   r1, r6
  FFF4F5A7  6601              mov.l   #0, r1
  FFF4F5A9  5945F4            movu.b  0F4h[r4], r5
  FFF4F5AC  6102              cmp     #0, r2
  FFF4F5AE  2126              bne.b   loc_FFF4F5D4  ; XREF OUT: 0xFFF4F5D4:loc_FFF4F5D4
  FFF4F5B0  6105              cmp     #0, r5
  FFF4F5B2  2022              beq.b   loc_FFF4F5D4  ; XREF OUT: 0xFFF4F5D4:loc_FFF4F5D4
  FFF4F5B4  FB22190C0000      mov.l   #byte_C19, r2  ; XREF OUT: 0x00000C19:byte_C19
  FFF4F5BA  6633              mov.l   #3, r3
  FFF4F5BC  EF61              mov.l   r6, r1
  FFF4F5BE  7F8F              smovf
  FFF4F5C0  6236              add     #3, r6
  FFF4F5C2  F8642F            mov.b   #2Fh, [r6] ; '/'
  FFF4F5C5  716101            add     #1, r6, r1
  FFF4F5C8  FB221C0C0000      mov.l   #byte_C1C, r2  ; XREF OUT: 0x00000C1C:byte_C1C
  FFF4F5CE  6633              mov.l   #3, r3
  FFF4F5D0  7F8F              smovf
  FFF4F5D2  6671              mov.l   #7, r1
loc_FFF4F5D4:
  ; XREF IN: 0xFFF4F5AE(Code_Near_Jump), 0xFFF4F5B2(Code_Near_Jump)
  FFF4F5D4  3F6601            rtsd    #4, r6-r6
