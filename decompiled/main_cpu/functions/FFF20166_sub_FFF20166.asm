; ============================================================================
; Function: sub_FFF20166
; Address:  0xFFF20166 - 0xFFF20179 (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF20160 (sub_FFF20142) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Call]
; ============================================================================

sub_FFF20166:
  ; XREF IN: 0xFFF20160(Code_Near_Call), 0xFFF2014F(Data_Offset)
  FFF20166  6603              mov.l   #0, r3
  FFF20168  FB222C57F5FF      mov.l   #sub_FFF5572C, r2  ; XREF OUT: 0xFFF5572C:sub_FFF5572C
  FFF2016E  EF34              mov.l   r3, r4
  FFF20170  66B1              mov.l   #0Bh, r1
  FFF20172  05FB0DFF          bsr.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
  FFF20176  6601              mov.l   #0, r1
  FFF20178  02                rts
