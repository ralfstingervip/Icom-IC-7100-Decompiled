; ============================================================================
; Function: sub_FFF24F9B
; Address:  0xFFF24F9B - 0xFFF24FE3 (size=72 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF10CE4 (sub_FFF10C32) [Code_Near_Call]
;   <- 0xFFF20C6E (sub_FFF20C2A) [Code_Near_Call]
;   <- 0xFFF213C2 (sub_FFF21368) [Code_Near_Call]
;   <- 0xFFF2143A (sub_FFF213F4) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF24EDF (sub_FFF24EDF) [Code_Near_Jump]
; ============================================================================

sub_FFF24F9B:
  ; XREF IN: 0xFFF10CE4(Code_Near_Call), 0xFFF20C6E(Code_Near_Call), 0xFFF213C2(Code_Near_Call), 0xFFF2143A(Code_Near_Call)
  FFF24F9B  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF24FA1  B94D              movu.w  0Ah[r4], r5
  FFF24FA3  6145              cmp     #4, r5
  FFF24FA5  203D              beq.b   loc_FFF24FE2  ; XREF OUT: 0xFFF24FE2:loc_FFF24FE2
  FFF24FA7  5B11              movu.b  r1, r1
  FFF24FA9  6101              cmp     #0, r1
  FFF24FAB  202F              beq.b   loc_FFF24FDA  ; XREF OUT: 0xFFF24FDA:loc_FFF24FDA
  FFF24FAD  6111              cmp     #1, r1
  FFF24FAF  2014              beq.b   loc_FFF24FC3  ; XREF OUT: 0xFFF24FC3:loc_FFF24FC3
  FFF24FB1  6121              cmp     #2, r1
  FFF24FB3  212F              bne.b   loc_FFF24FE2  ; XREF OUT: 0xFFF24FE2:loc_FFF24FE2
  FFF24FB5  FB422AC30000      mov.l   #byte_C32A, r4  ; XREF OUT: 0x0000C32A:byte_C32A
  FFF24FBB  B04D              movu.b  1[r4], r5
  FFF24FBD  6105              cmp     #0, r5
  FFF24FBF  211B              bne.b   loc_FFF24FDA  ; XREF OUT: 0xFFF24FDA:loc_FFF24FDA
  FFF24FC1  2E21              bra.b   loc_FFF24FE2  ; XREF OUT: 0xFFF24FE2:loc_FFF24FE2
loc_FFF24FC3:
  ; XREF IN: 0xFFF24FAF(Code_Near_Jump)
  FFF24FC3  FB422AC30000      mov.l   #byte_C32A, r4  ; XREF OUT: 0x0000C32A:byte_C32A
  FFF24FC9  5845              movu.b  [r4], r5
  FFF24FCB  6105              cmp     #0, r5
  FFF24FCD  210D              bne.b   loc_FFF24FDA  ; XREF OUT: 0xFFF24FDA:loc_FFF24FDA
  FFF24FCF  FB42FAAE0000      mov.l   #byte_AEFA, r4  ; XREF OUT: 0x0000AEFA:byte_AEFA
  FFF24FD5  5845              movu.b  [r4], r5
  FFF24FD7  6115              cmp     #1, r5
  FFF24FD9  19                bne.s   loc_FFF24FE2  ; XREF OUT: 0xFFF24FE2:loc_FFF24FE2
loc_FFF24FDA:
  ; XREF IN: 0xFFF24FAB(Code_Near_Jump), 0xFFF24FBF(Code_Near_Jump), 0xFFF24FCD(Code_Near_Jump)
  FFF24FDA  754264            mov.l   #64h, r2 ; 'd'
  FFF24FDD  6611              mov.l   #1, r1
  FFF24FDF  3800FF            bra.w   sub_FFF24EDF  ; XREF OUT: 0xFFF24EDF:sub_FFF24EDF
loc_FFF24FE2:
  ; XREF IN: 0xFFF24FA5(Code_Near_Jump), 0xFFF24FB3(Code_Near_Jump), 0xFFF24FC1(Code_Near_Jump), 0xFFF24FD9(Code_Near_Jump)
  FFF24FE2  02                rts
