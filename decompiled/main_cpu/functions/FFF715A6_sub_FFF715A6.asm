; ============================================================================
; Function: sub_FFF715A6
; Address:  0xFFF715A6 - 0xFFF715D5 (size=47 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF71A00 (sub_FFF718BC) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF715D5 (sub_FFF715D5) [Code_Near_Call]
;   -> 0xFFF71164 (sub_FFF71164) [Code_Near_Call]
;   -> 0xFFF70245 (sub_FFF70245) [Code_Near_Call]
; ============================================================================

sub_FFF715A6:
  ; XREF IN: 0xFFF71A00(Code_Near_Call)
  FFF715A6  7EA6              push.l  r6
  FFF715A8  754680            mov.l   #-80h, r6
loc_FFF715AB:
  ; XREF IN: 0xFFF715BE(Code_Near_Jump)
  FFF715AB  392A00            bsr.w   sub_FFF715D5  ; XREF OUT: 0xFFF715D5:sub_FFF715D5
  FFF715AE  6101              cmp     #0, r1
  FFF715B0  2909              blt.b   loc_FFF715B9  ; XREF OUT: 0xFFF715B9:loc_FFF715B9
  FFF715B2  39B2FB            bsr.w   sub_FFF71164  ; XREF OUT: 0xFFF71164:sub_FFF71164
  FFF715B5  6101              cmp     #0, r1
  FFF715B7  2819              bge.b   loc_FFF715D0  ; XREF OUT: 0xFFF715D0:loc_FFF715D0
loc_FFF715B9:
  ; XREF IN: 0xFFF715B0(Code_Near_Jump)
  FFF715B9  39ABFB            bsr.w   sub_FFF71164  ; XREF OUT: 0xFFF71164:sub_FFF71164
  FFF715BC  6016              sub     #1, r6
  FFF715BE  21ED              bne.b   loc_FFF715AB  ; XREF OUT: 0xFFF715AB:loc_FFF715AB
  FFF715C0  FB1200A744C0      mov.l   #-3FBB5900h, r1
  FFF715C6  057FECFF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF715CA  FB16FE            mov.l   #-2, r1
  FFF715CD  3F6601            rtsd    #4, r6-r6
loc_FFF715D0:
  ; XREF IN: 0xFFF715B7(Code_Near_Jump)
  FFF715D0  6601              mov.l   #0, r1
  FFF715D2  3F6601            rtsd    #4, r6-r6
