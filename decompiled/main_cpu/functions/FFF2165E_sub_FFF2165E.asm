; ============================================================================
; Function: sub_FFF2165E
; Address:  0xFFF2165E - 0xFFF2168C (size=46 bytes, chunks=1)
; Callers (18):
;   <- 0xFFF05839 (sub_FFF05814) [Code_Near_Call]
;   <- 0xFFF05987 (sub_FFF05910) [Code_Near_Call]
;   <- 0xFFF0A589 (sub_FFF0A529) [Code_Near_Call]
;   <- 0xFFF0A5C1 (sub_FFF0A5A9) [Code_Near_Call]
;   <- 0xFFF0B9A6 (sub_FFF0B9A2) [Code_Near_Call]
;   <- 0xFFF10B47 (sub_FFF10B47) [Code_Near_Call]
;   <- 0xFFF21345 (sub_FFF21333) [Code_Near_Call]
;   <- 0xFFF2137F (sub_FFF21368) [Code_Near_Call]
;   <- 0xFFF213A1 (sub_FFF21368) [Code_Near_Call]
;   <- 0xFFF2168E (sub_FFF2168C) [Code_Near_Call]
;   <- 0xFFF216C9 (sub_FFF216C7) [Code_Near_Call]
;   <- 0xFFF2174B (sub_FFF21736) [Code_Near_Call]
;   <- 0xFFF253B2 (sub_FFF253A1) [Code_Near_Call]
;   <- 0xFFF28C44 (sub_FFF28BE6) [Code_Near_Call]
;   <- 0xFFF35E10 (sub_FFF35D9B) [Code_Near_Call]
;   <- 0xFFF365FA (sub_FFF365D4) [Code_Near_Call]
;   <- 0xFFF3AE91 (sub_FFF3AE65) [Code_Near_Call]
;   <- 0xFFF3F06B (sub_FFF3EFFB) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
; ============================================================================

sub_FFF2165E:
  ; XREF IN: 0xFFF05839(Code_Near_Call), 0xFFF05987(Code_Near_Call), 0xFFF0A589(Code_Near_Call), 0xFFF0A5C1(Code_Near_Call), 0xFFF0B9A6(Code_Near_Call), 0xFFF10B47(Code_Near_Call), 0xFFF21345(Code_Near_Call), 0xFFF2137F(Code_Near_Call), ... (+10)
  FFF2165E  054C1F02          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF21662  6101              cmp     #0, r1
  FFF21664  2125              bne.b   loc_FFF21689  ; XREF OUT: 0xFFF21689:loc_FFF21689
  FFF21666  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF2166C  5A45B105          movu.b  5B1h[r4], r5
  FFF21670  6105              cmp     #0, r5
  FFF21672  200D              beq.b   loc_FFF2167F  ; XREF OUT: 0xFFF2167F:loc_FFF2167F
  FFF21674  FB4297C70000      mov.l   #byte_C797, r4  ; XREF OUT: 0x0000C797:byte_C797
  FFF2167A  5A416109          movu.b  961h[r4], r1
  FFF2167E  02                rts
loc_FFF2167F:
  ; XREF IN: 0xFFF21672(Code_Near_Jump)
  FFF2167F  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF21685  594143            movu.b  43h[r4], r1
  FFF21688  02                rts
loc_FFF21689:
  ; XREF IN: 0xFFF21664(Code_Near_Jump)
  FFF21689  6601              mov.l   #0, r1
  FFF2168B  02                rts
