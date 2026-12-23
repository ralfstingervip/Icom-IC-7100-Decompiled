; ============================================================================
; Function: sub_FFF5E7DB
; Address:  0xFFF5E7DB - 0xFFF5E825 (size=74 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5F717 (sub_FFF5F6C0) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF61566 (sub_FFF61566) [Code_Near_Call]
;   -> 0xFFF5CF0D (sub_FFF5CF0D) [Code_Near_Call]
;   -> 0xFFF61CBE (sub_FFF61CBE) [Code_Near_Call]
;   -> 0xFFF6158E (sub_FFF6158E) [Code_Near_Call]
; ============================================================================

sub_FFF5E7DB:
  ; XREF IN: 0xFFF5F717(Code_Near_Call)
  FFF5E7DB  7100C4            add     #-3Ch, sp, sp
  FFF5E7DE  EF01              mov.l   sp, r1
  FFF5E7E0  391AE6            bsr.w   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF5E7E3  FB4210150000      mov.l   #byte_1510, r4  ; XREF OUT: 0x00001510:byte_1510
  FFF5E7E9  E44003            mov.l   [r4], 3Ch+var_30[sp]
  FFF5E7EC  EF04              mov.l   sp, r4
  FFF5E7EE  710338            add     #3Ch+var_4, sp, r3
  FFF5E7F1  FB123B160100      mov.l   #byte_1163B, r1  ; XREF OUT: 0x0001163B:byte_1163B
  FFF5E7F7  6602              mov.l   #0, r2
  FFF5E7F9  396D2D            bsr.w   sub_FFF61566  ; XREF OUT: 0xFFF61566:sub_FFF61566
  FFF5E7FC  3911E7            bsr.w   sub_FFF5CF0D  ; XREF OUT: 0xFFF5CF0D:sub_FFF5CF0D
  FFF5E7FF  CF15              mov.b   r1, r5
  FFF5E801  6105              cmp     #0, r5
  FFF5E803  211E              bne.b   loc_FFF5E821  ; XREF OUT: 0xFFF5E821:loc_FFF5E821
  FFF5E805  FB5214150000      mov.l   #byte_1514, r5  ; XREF OUT: 0x00001514:byte_1514
  FFF5E80B  EC52              mov.l   [r5], r2
  FFF5E80D  AB81              mov.l   3Ch+var_4[sp], r1
  FFF5E80F  6603              mov.l   #0, r3
  FFF5E811  05AD3400          bsr.a   sub_FFF61CBE  ; XREF OUT: 0xFFF61CBE:sub_FFF61CBE
  FFF5E815  AB81              mov.l   3Ch+var_4[sp], r1
  FFF5E817  6602              mov.l   #0, r2
  FFF5E819  39752D            bsr.w   sub_FFF6158E  ; XREF OUT: 0xFFF6158E:sub_FFF6158E
  FFF5E81C  39F1E6            bsr.w   sub_FFF5CF0D  ; XREF OUT: 0xFFF5CF0D:sub_FFF5CF0D
  FFF5E81F  EF15              mov.l   r1, r5
loc_FFF5E821:
  ; XREF IN: 0xFFF5E803(Code_Near_Jump)
  FFF5E821  CF51              mov.b   r5, r1
  FFF5E823  670F              rtsd    #0Fh
