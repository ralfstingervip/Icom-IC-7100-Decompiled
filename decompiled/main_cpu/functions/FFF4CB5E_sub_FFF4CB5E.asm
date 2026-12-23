; ============================================================================
; Function: sub_FFF4CB5E
; Address:  0xFFF4CB5E - 0xFFF4CB7D (size=31 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF10482 (sub_FFF103F4) [Code_Near_Jump]
;   <- 0xFFF201CC (sub_FFF20179) [Code_Near_Call]
;   <- 0xFFF2246C (sub_FFF223EC) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF58C80 (sub_FFF58C80) [Code_Near_Call]
;   -> 0xFFF5A82B (sub_FFF5A82B) [Code_Near_Call]
;   -> 0xFFF4CB7D (sub_FFF4CB7D) [Code_Near_Call]
; ============================================================================

sub_FFF4CB5E:
  ; XREF IN: 0xFFF10482(Code_Near_Jump), 0xFFF201CC(Code_Near_Call), 0xFFF2246C(Code_Near_Call)
  FFF4CB5E  7EA6              push.l  r6
  FFF4CB60  EF16              mov.l   r1, r6
  FFF4CB62  051EC100          bsr.a   sub_FFF58C80  ; XREF OUT: 0xFFF58C80:sub_FFF58C80
  FFF4CB66  6101              cmp     #0, r1
  FFF4CB68  2012              beq.b   loc_FFF4CB7A  ; XREF OUT: 0xFFF4CB7A:loc_FFF4CB7A
  FFF4CB6A  05C1DC00          bsr.a   sub_FFF5A82B  ; XREF OUT: 0xFFF5A82B:sub_FFF5A82B
  FFF4CB6E  6101              cmp     #0, r1
  FFF4CB70  1A                bne.s   loc_FFF4CB7A  ; XREF OUT: 0xFFF4CB7A:loc_FFF4CB7A
  FFF4CB71  6613              mov.l   #1, r3
  FFF4CB73  6601              mov.l   #0, r1
  FFF4CB75  5B62              movu.b  r6, r2
  FFF4CB77  390600            bsr.w   sub_FFF4CB7D  ; XREF OUT: 0xFFF4CB7D:sub_FFF4CB7D
loc_FFF4CB7A:
  ; XREF IN: 0xFFF4CB68(Code_Near_Jump), 0xFFF4CB70(Code_Near_Jump)
  FFF4CB7A  3F6601            rtsd    #4, r6-r6
